import '../entities/audio_entity.dart';

abstract class AudioRepository {
  Future<List<AudioEntity>> getAudioList({String lang = 'zh-tw', int page = 1});
}
