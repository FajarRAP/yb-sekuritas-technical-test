import '../../domain/entities/user_entity.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/register_use_case.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserEntity> login(LoginUseCaseParams params);
  Future<String> register(RegisterUseCaseParams params);
  Future<String> logout();
}
