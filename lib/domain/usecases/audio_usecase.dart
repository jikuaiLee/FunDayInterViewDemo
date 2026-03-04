import '../repositories/audio_repository.dart';
import '../entities/audio_entity.dart';

class AudioUseCase {
  final AudioRepository _repo;

  AudioUseCase(this._repo);

  Future<List<AudioEntity>> getAudioList({String lang = 'zh-tw', int page = 1}) {
    return _repo.getAudioList(lang: lang, page: page);
  }

  Future<String?> getLocalPath(int id, String ext) {
    return _repo.getLocalPath(id, ext);
  }

  Future<String> downloadAudio(String url, String fileName) {
    return _repo.downloadAudio(url, fileName);
  }
}
