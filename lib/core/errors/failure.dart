import 'package:equatable/equatable.dart';

class Failure extends Equatable {
  const Failure({this.message = 'An error occurred', this.statusCode = 500});

  final String message;
  final int statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message, super.statusCode});
}

class ServerFailure extends Failure {
  const ServerFailure({super.message, super.statusCode});
}

class CacheFailure extends Failure {
  const CacheFailure({super.message, super.statusCode});
}
