part of 'register_cubit.dart';

enum RegisterStatus { initial, inProgress, success, failure }

class RegisterState extends Equatable {
  const RegisterState({
    this.status = .initial,
    this.fullname = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isObscure = true,
    this.isObscureConfirm = true,
    this.message,
    this.failure,
  });

  // Status
  final RegisterStatus status;

  // State Properties
  final String fullname;
  final String email;
  final String password;
  final String confirmPassword;
  final bool isObscure;
  final bool isObscureConfirm;

  // Success
  final String? message;

  // Failure
  final Failure? failure;

  RegisterState copyWith({
    RegisterStatus? status,
    String? fullname,
    String? email,
    String? password,
    String? confirmPassword,
    bool? isObscure,
    bool? isObscureConfirm,
    String? message,
    Failure? failure,
  }) {
    return RegisterState(
      status: status ?? this.status,
      fullname: fullname ?? this.fullname,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isObscure: isObscure ?? this.isObscure,
      isObscureConfirm: isObscureConfirm ?? this.isObscureConfirm,
      message: message ?? this.message,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [
    status,
    fullname,
    email,
    password,
    confirmPassword,
    isObscure,
    isObscureConfirm,
    message,
    failure,
  ];
}
