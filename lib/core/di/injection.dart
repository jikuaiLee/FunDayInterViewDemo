import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../data/services/audio_service.dart';
import '../../data/repositories/audio_repository_impl.dart';
import '../../domain/repositories/audio_repository.dart';
import '../../presentation/viewmodels/home_viewmodel.dart';

final sl = GetIt.instance;

void init() {
  // --- Core ---
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(
      baseUrl: 'https://www.travel.taipei/open-api/',
      interceptors: [LogInterceptor(responseBody: true, requestBody: true)],
    ),
  );

  // --- Data ---
  sl.registerLazySingleton<AudioService>(() => AudioService(sl<ApiClient>()));
  sl.registerLazySingleton<AudioRepository>(
    () => AudioRepositoryImpl(sl<AudioService>()),
  );

  // --- ViewModels ---
  sl.registerLazySingleton(() => HomeViewModel(sl<AudioRepository>()));
}
