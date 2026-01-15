import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/usecase/use_case.dart';
import '../../../domain/use_cases/login_use_case.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required LoginUseCase loginUseCase})
    : _loginUseCase = loginUseCase,
      super(const LoginState());

  final LoginUseCase _loginUseCase;

  Future<void> login() async {
    emit(state.copyWith(status: .inProgress));

    final params = LoginUseCaseParams(
      email: state.email,
      password: state.password,
    );
    final result = await _loginUseCase(params);

    result.fold(
      (failure) => emit(state.copyWith(status: .failure, failure: failure)),
      (user) =>
          emit(state.copyWith(status: .success, message: 'Login successful')),
    );
  }

  void emailChanged(String? value) => emit(state.copyWith(email: value));

  void passwordChanged(String? value) => emit(state.copyWith(password: value));

  void toggleObscure() => emit(state.copyWith(isObscure: !state.isObscure));
}
