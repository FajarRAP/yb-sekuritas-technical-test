import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../repositories/auth_repository.dart';

class VerifyOtpUseCase implements UseCase<String, VerifyOtpUseCaseParams> {
  const VerifyOtpUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, String>> execute(VerifyOtpUseCaseParams params) {
    // TODO: implement execute
    throw UnimplementedError();
  }
}

class VerifyOtpUseCaseParams extends Equatable {
  const VerifyOtpUseCaseParams({
    required this.email,
    required this.type,
    required this.otp,
  });

  final String email;
  final String type; // 'registration' or 'password_reset' or else
  final String otp;

  @override
  List<Object> get props => [email, type, otp];
}
