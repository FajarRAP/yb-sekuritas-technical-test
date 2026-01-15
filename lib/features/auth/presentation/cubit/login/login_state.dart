part of 'login_cubit.dart';

enum LoginStatus { initial, inProgress, success, failure }

class LoginState extends Equatable {
  const LoginState({
    this.status = .initial,
    this.email = '',
    this.password = '',
    this.isObscure = true,
    this.message,
    this.failure,
  });

  // Status
  final LoginStatus status;

  // State Properties
  final String email;
  final String password;
  final bool isObscure;

  // Success
  final String? message;

  // Failure
  final Failure? failure;

  LoginState copyWith({
    LoginStatus? status,
    String? email,
    String? password,
    bool? isObscure,
    String? message,
    Failure? failure,
  }) {
    return LoginState(
      status: status ?? this.status,
      email: email ?? this.email,
      password: password ?? this.password,
      isObscure: isObscure ?? this.isObscure,
      message: message ?? this.message,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [
    status,
    email,
    password,
    isObscure,
    message,
    failure,
  ];
}
