import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/user_entity.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, UserEntity>> login();
  Future<Either<Failure, String>> register();
  Future<Either<Failure, String>> logout();
}
