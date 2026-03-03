import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../services/api_services.dart';

class AudioService {
  final ApiService apiService;

  AudioService(this.apiService);

  Future<dynamic> getAudioList({String lang = 'zh-tw', int page = 1}) async {
    return await apiService.get('$lang/Media/Audio', query: {'page': page});
  }

  /// 檢查檔案路徑
  Future<String?> getDownloadedPath(int id, String ext) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/audio_$id.$ext';
    return File(path).existsSync() ? path : null;
  }

  //下載檔案
  Future<String> downloadAudio(
    String url,
    String fileName, {
    Function(double)? onProgress,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/$fileName';
    await apiService.download(url, savePath, onProgress: onProgress);
    return savePath;
  }
}
