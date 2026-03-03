import 'package:flutter/material.dart';
import 'package:funday_interview_demo/domain/entities/audio_entity.dart';
import 'package:funday_interview_demo/data/models/app_module.dart';
import 'package:funday_interview_demo/domain/usecases/get_audio_list_usecase.dart';
import 'package:funday_interview_demo/data/services/audio_service.dart';
import 'audio_player_page.dart';

enum DownloadStatus { download, loading, downloaded }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GetAudioListUseCase _getAudioListUseCase = sl<GetAudioListUseCase>();
  final AudioService _audioService = sl<AudioService>();

  List<AudioEntity> audios = [];
  bool isLoading = true;
  String? errorMessage;

  Map<int, DownloadStatus> itemStatus = {};
  // 已下載的本機路徑
  Map<int, String> localPaths = {};

  @override
  void initState() {
    super.initState();
    _fetchAudios();
  }

  Future<void> _fetchAudios() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await _getAudioListUseCase();

      //檢查檔案是否已下載
      final checks = await Future.wait(
        result.map((audio) async {
          final ext = audio.fileExt ?? 'mp3';
          final path = await _audioService.getDownloadedPath(audio.id, ext);
          return (audio: audio, localPath: path);
        }),
      );

      setState(() {
        audios = result;
        for (final item in checks) {
          final id = item.audio.id;
          if (item.localPath != null) {
            itemStatus[id] = DownloadStatus.downloaded;
            localPaths[id] = item.localPath!;
          } else {
            itemStatus[id] = DownloadStatus.download;
          }
        }
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load data: $e';
        isLoading = false;
      });
    }
  }

  Future<void> _downloadAudio(AudioEntity audio) async {
    setState(() => itemStatus[audio.id] = DownloadStatus.loading);

    try {
      final ext = audio.fileExt ?? 'mp3';
      final fileName = 'audio_${audio.id}.$ext';

      final localPath = await _audioService.downloadAudio(audio.url, fileName);

      setState(() {
        localPaths[audio.id] = localPath;
        itemStatus[audio.id] = DownloadStatus.downloaded;
      });
    } catch (e) {
      setState(() => itemStatus[audio.id] = DownloadStatus.download);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('下載失敗：$e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'FUNDAY',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _fetchAudios, child: const Text('重試')),
          ],
        ),
      );
    }

    if (audios.isEmpty) {
      return const Center(child: Text('No audios found.'));
    }

    return ListView.builder(
      itemCount: audios.length,
      itemBuilder: (context, index) {
        final audio = audios[index];
        final status = itemStatus[audio.id] ?? DownloadStatus.download;

        return Column(
          children: [
            // 第一項補上 Divider
            if (index == 0)
              const Divider(
                height: 1,
                thickness: 1.5,
                color: Color(0xFFEEEEEE),
              ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          audio.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (status == DownloadStatus.download) {
                            _downloadAudio(audio);
                          } else if (status == DownloadStatus.downloaded) {
                            final localPath = localPaths[audio.id]!;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AudioPlayerPage(
                                  audio: audio,
                                  localPath: localPath,
                                ),
                              ),
                            );
                          }
                        },
                        child: _buildStatusWidget(status),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      audio.modified.substring(5, 16),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1.5, color: Color(0xFFEEEEEE)),
          ],
        );
      },
    );
  }

  Widget _buildStatusWidget(DownloadStatus status) {
    switch (status) {
      case DownloadStatus.loading:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2.0),
            ),
            SizedBox(width: 8),
            Text('下載中', style: TextStyle(fontSize: 14)),
          ],
        );
      case DownloadStatus.downloaded:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.play_arrow), SizedBox(width: 4), Text('播放')],
        );
      case DownloadStatus.download:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.download), SizedBox(width: 4), Text('下載')],
        );
    }
  }
}
