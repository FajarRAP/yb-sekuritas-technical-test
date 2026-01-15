import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase implements UseCase<String, NoParams> {
  const LogoutUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, String>> execute(NoParams params) async {
    return await authRepository.logout();
  }
}
