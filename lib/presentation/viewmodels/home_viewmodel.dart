import 'package:flutter/foundation.dart';
import '../../domain/entities/audio_entity.dart';
import '../../domain/repositories/audio_repository.dart';

enum DownloadStatus { idle, downloading, done }

class HomeViewModel extends ChangeNotifier {
  final AudioRepository _repo;

  HomeViewModel(this._repo);

  List<AudioEntity> _audios = [];
  List<AudioEntity> get audios => _audios;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  bool _hasMore = true;
  bool get hasMore => _hasMore;

  int _currentPage = 1;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final Map<int, DownloadStatus> _downloadStatuses = {};
  final Map<int, String> _localPaths = {};

  DownloadStatus getStatus(int id) =>
      _downloadStatuses[id] ?? DownloadStatus.idle;

  String? getLocalPath(int id) => _localPaths[id];

  Future<void> fetchAudios() async {
    _isLoading = true;
    _errorMessage = null;
    _currentPage = 1;  
    _hasMore = true;
    notifyListeners();

    try {
      final result = await _repo.getAudioList(page: 1);

      await _checkDownloadStatuses(result);

      _audios = result;
      if (result.isEmpty) _hasMore = false;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final result = await _repo.getAudioList(page: _currentPage + 1);

      if (result.isEmpty) {
        _hasMore = false;
      } else {
        _currentPage++;
        await _checkDownloadStatuses(result);
        _audios = [..._audios, ...result];
      }
    } catch (_) {
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> _checkDownloadStatuses(List<AudioEntity> items) async {
    await Future.wait(items.map((audio) async {
      final ext = audio.fileExt ?? 'mp3';
      final path = await _repo.getLocalPath(audio.id, ext);
      if (path != null) {
        _downloadStatuses[audio.id] = DownloadStatus.done;
        _localPaths[audio.id] = path;
      } else {
        _downloadStatuses[audio.id] = DownloadStatus.idle;
      }
    }));
  }

  Future<void> download(AudioEntity audio) async {
    _downloadStatuses[audio.id] = DownloadStatus.downloading;
    notifyListeners();

    try {
      final ext = audio.fileExt ?? 'mp3';
      final fileName = 'audio_${audio.id}.$ext';
      final path = await _repo.downloadAudio(audio.url, fileName);

      _localPaths[audio.id] = path;
      _downloadStatuses[audio.id] = DownloadStatus.done;
    } catch (e) {
      _downloadStatuses[audio.id] = DownloadStatus.idle;
      rethrow;
    } finally {
      notifyListeners();
    }
  }
}
