import 'package:dio/dio.dart';
import 'dart:developer' as dev;
import '../error/exceptions.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient({
    required String baseUrl,
    int connectTimeout = 15000,
    int receiveTimeout = 15000,
    Map<String, dynamic>? headers,
    List<Interceptor>? interceptors,
  }) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(milliseconds: connectTimeout),
        receiveTimeout: Duration(milliseconds: receiveTimeout),
        headers: {'Accept': 'application/json', ...?headers},
      ),
    );

    _dio.interceptors.addAll(interceptors ?? [_defaultInterceptor()]);
  }

  Interceptor _defaultInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        dev.log('[API] ${options.method} ${options.uri}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        dev.log('[API] Response: ${response.statusCode}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        dev.log('[API] Error: ${e.message}');
        if (e.response?.statusCode == 401) {
          dev.log('Token 過期 重新登入');
        }
        return handler.next(e);
      },
    );
  }

  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    try {
      return await _dio.get(path, queryParameters: query);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkException();
      }
      throw ServerException(
        e.message ?? '未知錯誤',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> download(
    String url,
    String savePath, {
    Function(double)? onProgress,
  }) async {
    try {
      await _dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (onProgress != null && total > 0) {
            onProgress(received / total);
          }
        },
      );
    } on DioException catch (e) {
      throw DownloadException('下載失敗: ${e.message}');
    }
  }
}
