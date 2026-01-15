import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/respository_handler_mixin.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/register_use_case.dart';
import '../../domain/use_cases/send_otp_use_case.dart';
import '../../domain/use_cases/verify_otp_use_case.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';

class AuthRepositoryImpl with RepositoryHandlerMixin implements AuthRepository {
  const AuthRepositoryImpl({
    required this.authLocalDataSource,
    required this.authRemoteDataSource,
  });

  final AuthLocalDataSource authLocalDataSource;
  final AuthRemoteDataSource authRemoteDataSource;

  @override
  Future<Either<Failure, UserEntity>> login(LoginUseCaseParams params) async {
    return await handleRepositoryRequest(() async {
      final result = await authRemoteDataSource.login(params);
      await authLocalDataSource.cacheTokens(
        accessToken: result.accessToken,
        refreshToken: result.refreshToken,
      );

      return result.user.toEntity();
    });
  }

  @override
  Future<Either<Failure, String>> register(RegisterUseCaseParams params) async {
    return await handleRepositoryRequest(() async {
      final result = await authRemoteDataSource.register(params);

      return result;
    });
  }

  @override
  Future<Either<Failure, String>> logout() async {
    return await handleRepositoryRequest(() async {
      final result = await authRemoteDataSource.logout();
      await authLocalDataSource.clearCache();

      return result;
    });
  }

  @override
  Future<Either<Failure, String>> sendOtp(SendOtpUseCaseParams params) async {
    return await handleRepositoryRequest(() async {
      final result = await authRemoteDataSource.sendOtp(params);

      return result;
    });
  }

  @override
  Future<Either<Failure, String>> verifyOtp(VerifyOtpUseCaseParams params) async {
    return await handleRepositoryRequest(() async {
      final result = await authRemoteDataSource.verifyOtp(params);

      return result;
    });
  }
}
