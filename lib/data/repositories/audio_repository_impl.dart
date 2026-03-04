import '../../domain/repositories/audio_repository.dart';
import '../../domain/entities/audio_entity.dart';
import '../services/audio_service.dart';

class AudioRepositoryImpl implements AudioRepository {
  final AudioService _audioService;

  AudioRepositoryImpl(this._audioService);

  @override
  Future<List<AudioEntity>> getAudioList({
    String lang = 'zh-tw',
    int page = 1,
  }) async {
    final response = await _audioService.getAudioList(lang: lang, page: page);
    if (response != null && response.data != null) {
      final List<dynamic> dataList = response.data['data'] ?? [];
      return dataList.map((json) => AudioEntity.fromJson(json)).toList();
    }
    return [];
  }

  @override
  Future<String?> getLocalPath(int id, String ext) {
    return _audioService.getDownloadedPath(id, ext);
  }

  @override
  Future<String> downloadAudio(String url, String fileName) {
    return _audioService.downloadAudio(url, fileName);
  }
}
