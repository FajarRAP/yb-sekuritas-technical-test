import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<String, RegisterUseCaseParams> {
  const RegisterUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, String>> execute(RegisterUseCaseParams params) async {
    return await authRepository.register(params);
  }
}

class RegisterUseCaseParams extends Equatable {
  const RegisterUseCaseParams({
    required this.fullname,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  final String fullname;
  final String email;
  final String password;
  final String confirmPassword;

  @override
  List<Object?> get props => [fullname, email, password, confirmPassword];
}
