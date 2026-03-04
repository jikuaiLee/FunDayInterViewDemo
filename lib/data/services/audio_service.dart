import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../core/network/api_client.dart';

class AudioService {
  final ApiClient _apiClient;

  AudioService(this._apiClient);

  Future<dynamic> getAudioList({String lang = 'zh-tw', int page = 1}) async {
    return await _apiClient.get('$lang/Media/Audio', query: {'page': page});
  }

  Future<String?> getDownloadedPath(int id, String ext) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/audio_$id.$ext';
    return File(path).existsSync() ? path : null;
  }

  Future<String> downloadAudio(String url, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/$fileName';
    await _apiClient.download(url, savePath);
    return savePath;
  }
}
