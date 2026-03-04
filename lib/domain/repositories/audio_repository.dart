import '../entities/audio_entity.dart';

abstract class AudioRepository {
  Future<List<AudioEntity>> getAudioList({String lang = 'zh-tw', int page = 1});

  /// 回傳本機路徑，還沒下載過就回傳 null
  Future<String?> getLocalPath(int id, String ext);

  Future<String> downloadAudio(String url, String fileName);
}
