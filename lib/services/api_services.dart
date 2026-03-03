import 'package:dio/dio.dart';
import 'dart:developer' as dev;

class ApiService {
  late final Dio _dio;

  ApiService({
    String baseUrl = 'https://www.travel.taipei/open-api/',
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

    // 添加自定義 interceptors
    _dio.interceptors.addAll(interceptors ?? [_defaultInterceptor()]);
  }

  // 預設 interceptor：用於 logging 和 error handling
  Interceptor _defaultInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        dev.log('Request: ${options.method} ${options.uri}'); // log 請求
        return handler.next(options);
      },
      onResponse: (response, handler) {
        dev.log('Response: ${response.statusCode}'); // log 回應
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        dev.log('Error: ${e.message}'); // log 錯誤
        if (e.response?.statusCode == 401) {}
        return handler.next(e);
      },
    );
  }

  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    try {
      return await _dio.get(path, queryParameters: query);
    } on DioException catch (e) {
      throw Exception('API error: ${e.message}');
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
      throw Exception('Download error: ${e.message}');
    }
  }
}
