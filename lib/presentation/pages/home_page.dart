import 'package:flutter/material.dart';
import 'package:funday_interview_demo/domain/entities/audio_entity.dart';
import 'package:funday_interview_demo/data/models/app_module.dart';
import 'package:funday_interview_demo/domain/usecases/get_audio_list_usecase.dart';
import 'audio_player_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GetAudioListUseCase _getAudioListUseCase = sl<GetAudioListUseCase>();
  List<AudioEntity> audios = [];
  bool isLoading = true;
  String? errorMessage;

  Map<int, String> itemStatus = {};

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
      setState(() {
        audios = result;
        for (var audio in audios) {
          itemStatus[audio.id] = 'download';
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
    setState(() {
      itemStatus[audio.id] = 'loading';
    });

    // Simulate download
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      itemStatus[audio.id] = 'downloaded';
    });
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
            ElevatedButton(onPressed: _fetchAudios, child: const Text('Retry')),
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
        final status = itemStatus[audio.id] ?? 'download';
        return Column(
          children: [
            // 第一項補上Divider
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
                          if (status == 'download') {
                            _downloadAudio(audio);
                          } else if (status == 'downloaded') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AudioPlayerPage(audio: audio),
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

            // Botton line
            const Divider(height: 1, thickness: 1.5, color: Color(0xFFEEEEEE)),
          ],
        );
      },
    );
  }

  Widget _buildStatusWidget(String status) {
    switch (status) {
      case 'loading':
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2.0),
            ),
            SizedBox(width: 8),
            Text('載入中'),
          ],
        );
      case 'downloaded':
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.play_arrow), SizedBox(width: 4), Text('播放')],
        );
      case 'download':
      default:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.download), SizedBox(width: 4), Text('下載')],
        );
    }
  }
}
