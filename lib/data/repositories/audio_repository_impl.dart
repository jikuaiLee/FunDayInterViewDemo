import '../../domain/repositories/audio_repository.dart';
import '../../domain/entities/audio_entity.dart';
import '../services/audio_service.dart';

class AudioRepositoryImpl implements AudioRepository {
  final AudioService audioService;

  AudioRepositoryImpl(this.audioService);

  @override
  Future<List<AudioEntity>> getAudioList({
    String lang = 'zh-tw',
    int page = 1,
  }) async {
    final response = await audioService.getAudioList(lang: lang, page: page);
    if (response != null && response.data != null) {
      final List<dynamic> dataList = response.data['data'] ?? [];
      return dataList.map((json) => AudioEntity.fromJson(json)).toList();
    }
    return [];
  }
}
