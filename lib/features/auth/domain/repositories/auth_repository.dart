import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/user_entity.dart';
import '../use_cases/login_use_case.dart';
import '../use_cases/register_use_case.dart';
import '../use_cases/send_otp_use_case.dart';
import '../use_cases/verify_otp_use_case.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, UserEntity>> login(LoginUseCaseParams params);
  Future<Either<Failure, String>> register(RegisterUseCaseParams params);
  Future<Either<Failure, String>> logout();
  Future<Either<Failure, String>> sendOtp(SendOtpUseCaseParams params);
  Future<Either<Failure, String>> verifyOtp(VerifyOtpUseCaseParams params);
}
