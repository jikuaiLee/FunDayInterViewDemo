import 'package:dio/dio.dart';
import 'package:funday_interview_demo/services/api_services.dart';
import 'package:get_it/get_it.dart';

import '../services/audio_service.dart';
import '../repositories/audio_repository_impl.dart';
import '../../domain/repositories/audio_repository.dart';
import '../../domain/usecases/get_audio_list_usecase.dart';

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<ApiService>(
    () => ApiService(
      baseUrl: 'https://www.travel.taipei/open-api/',
      connectTimeout: 15000,
      receiveTimeout: 15000,
      headers: {'Accept-Language': 'zh-TW'},
      interceptors: [LogInterceptor(responseBody: true, requestBody: true)],
    ),
  );

  sl.registerLazySingleton<AudioService>(() => AudioService(sl<ApiService>()));

  sl.registerLazySingleton<AudioRepository>(
    () => AudioRepositoryImpl(sl<AudioService>()),
  );

  sl.registerLazySingleton<GetAudioListUseCase>(
    () => GetAudioListUseCase(sl<AudioRepository>()),
  );
}
