import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../repositories/auth_repository.dart';

class SendOtpUseCase implements UseCase<String, SendOtpUseCaseParams> {
  const SendOtpUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, String>> execute(SendOtpUseCaseParams params) async {
    // TODO: implement execute
    throw UnimplementedError();
  }
}

class SendOtpUseCaseParams extends Equatable {
  const SendOtpUseCaseParams({required this.email, required this.type});

  final String email;
  final String type; // 'registration' or 'password_reset' or else

  @override
  List<Object> get props => [email, type];
}
