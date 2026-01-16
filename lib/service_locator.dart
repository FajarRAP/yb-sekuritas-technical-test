import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'common/constants/app_configs.dart';
import 'core/presentation/cubit/internet_cubit.dart';
import 'core/services/network_info_service.dart';
import 'core/utils/json_reader.dart';
import 'features/auth/data/data_sources/auth_local_data_source.dart';
import 'features/auth/data/data_sources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/use_cases/login_use_case.dart';
import 'features/auth/domain/use_cases/logout_use_case.dart';
import 'features/auth/domain/use_cases/register_use_case.dart';
import 'features/auth/domain/use_cases/send_otp_use_case.dart';
import 'features/auth/domain/use_cases/verify_otp_use_case.dart';
import 'features/auth/presentation/cubit/login/login_cubit.dart';
import 'features/auth/presentation/cubit/register/register_cubit.dart';
import 'features/auth/presentation/cubit/verify_otp/verify_otp_cubit.dart';
import 'features/news/data/data_sources/news_remote_data_source.dart';
import 'features/news/data/repositories/news_repository_impl.dart';
import 'features/news/domain/repositories/news_repository.dart';
import 'features/news/domain/use_cases/fetch_news_use_case.dart';
import 'features/news/presentation/cubit/news_list/news_list_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt
    ..registerSingleton(const JsonReader())
    ..registerSingleton(const FlutterSecureStorage())
    ..registerSingleton<NetworkInfoService>(
      NetworkInfoServiceImpl(internetConnection: InternetConnection()),
    );

  // Auth Feature
  getIt
    ..registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(secureStorage: getIt()),
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(jsonReader: getIt()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        authLocalDataSource: getIt(),
        authRemoteDataSource: getIt(),
      ),
    )
    ..registerSingleton(LoginUseCase(authRepository: getIt()))
    ..registerSingleton(RegisterUseCase(authRepository: getIt()))
    ..registerSingleton(LogoutUseCase(authRepository: getIt()))
    ..registerSingleton(SendOtpUseCase(authRepository: getIt()))
    ..registerSingleton(VerifyOtpUseCase(authRepository: getIt()))
    ..registerFactory(() => LoginCubit(loginUseCase: getIt()))
    ..registerFactory(() => RegisterCubit(registerUseCase: getIt()))
    ..registerFactory(
      () => VerifyOtpCubit(sendOtpUseCase: getIt(), verifyOtpUseCase: getIt()),
    );

  // News Feature
  getIt
    ..registerLazySingleton<NewsRemoteDataSource>(
      () => NewsRemoteDataSourceImpl(
        dio: Dio(
          BaseOptions(
            baseUrl: AppConfigs.newsApiUrl,
            connectTimeout: const Duration(
              milliseconds: AppConfigs.connectionTimeout,
            ),
            receiveTimeout: const Duration(
              milliseconds: AppConfigs.receiveTimeout,
            ),
          ),
        ),
      ),
    )
    ..registerLazySingleton<NewsRepository>(
      () => NewsRepositoryImpl(newsRemoteDataSource: getIt()),
    )
    ..registerSingleton(FetchNewsUseCase(newsRepository: getIt()))
    ..registerFactory(() => NewsListCubit(fetchNewsUseCase: getIt()));

  getIt.registerFactory(() => InternetCubit(networkInfoService: getIt()));
}
