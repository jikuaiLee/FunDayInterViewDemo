import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/audio_entity.dart';
import '../viewmodels/home_viewmodel.dart';
import 'audio_player_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().fetchAudios();
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<HomeViewModel>().loadMore();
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
      body: _buildBody(context),
    );
  }

  Widget _buildLoadMoreIndicator(HomeViewModel vm) {
    if (vm.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (!vm.hasMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            '已載入全部',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildBody(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(vm.errorMessage!,),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => vm.fetchAudios(),
              child: const Text('重試'),
            ),
          ],
        ),
      );
    }

    if (vm.audios.isEmpty) {
      return const Center(child: Text('目前沒有音檔'));
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: vm.audios.length + 1,
      itemBuilder: (context, index) {
        if (index < vm.audios.length) {
          final audio = vm.audios[index];
          return _AudioListTile(audio: audio, isFirst: index == 0);
        }
        return _buildLoadMoreIndicator(vm);
      },
    );
  }
}

class _AudioListTile extends StatelessWidget {
  final AudioEntity audio;
  final bool isFirst;
  const _AudioListTile({required this.audio, this.isFirst = false});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final status = vm.getStatus(audio.id);

    return Column(
      children: [
        if (isFirst)
          const Divider(height: 1, thickness: 1.5, color: Color(0xFFEEEEEE)),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                    onTap: () => _handleTap(context, vm, status),
                    child: _buildAction(status),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  audio.modified.substring(5, 16),
                  style: const TextStyle(color: Colors.black, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1.5, color: Color(0xFFEEEEEE)),
      ],
    );
  }

  Widget _buildAction(DownloadStatus status) {
    switch (status) {
      case DownloadStatus.downloading:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 8),
            Text('下載中', style: TextStyle(fontSize: 14)),
          ],
        );
      case DownloadStatus.done:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.play_arrow), SizedBox(width: 4), Text('播放')],
        );
      case DownloadStatus.idle:
        return const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.download), SizedBox(width: 4), Text('下載')],
        );
    }
  }

  void _handleTap(
    BuildContext context,
    HomeViewModel vm,
    DownloadStatus status,
  ) async {
    if (status == DownloadStatus.idle) {
      try {
        await vm.download(audio);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$e'), backgroundColor: Colors.red),
          );
        }
      }
    } else if (status == DownloadStatus.done) {
      final localPath = vm.getLocalPath(audio.id);
      if (localPath != null) {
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
    }
  }
}
