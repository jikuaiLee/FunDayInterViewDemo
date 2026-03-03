import '../../services/api_services.dart';

class AudioService {
  final ApiService apiService;

  AudioService(this.apiService);

  Future<dynamic> getAudioList({String lang = 'zh-tw', int page = 1}) async {
    return await apiService.get('$lang/Media/Audio', query: {'page': page});
  }
}
