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
    notifyListeners();

    try {
      final result = await _repo.getAudioList();

      // 批次檢查哪些已經下載過
      await Future.wait(result.map((audio) async {
        final ext = audio.fileExt ?? 'mp3';
        final path = await _repo.getLocalPath(audio.id, ext);
        if (path != null) {
          _downloadStatuses[audio.id] = DownloadStatus.done;
          _localPaths[audio.id] = path;
        } else {
          _downloadStatuses[audio.id] = DownloadStatus.idle;
        }
      }));

      _audios = result;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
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
