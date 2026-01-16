import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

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

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt
    ..registerSingleton(const JsonReader())
    ..registerSingleton(const FlutterSecureStorage())
    ..registerSingleton<NetworkInfoService>(
      NetworkInfoServiceImpl(internetConnection: InternetConnection()),
    );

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

  getIt.registerFactory(() => InternetCubit(networkInfoService: getIt()));
}
