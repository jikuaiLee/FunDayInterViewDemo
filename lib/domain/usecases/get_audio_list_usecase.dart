import '../repositories/audio_repository.dart';
import '../entities/audio_entity.dart';

class GetAudioListUseCase {
  final AudioRepository repository;

  GetAudioListUseCase(this.repository);

  Future<List<AudioEntity>> call({String lang = 'zh-tw', int page = 1}) {
    return repository.getAudioList(lang: lang, page: page);
  }
}
