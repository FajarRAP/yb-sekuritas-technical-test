import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/usecase/use_case.dart';
import '../../../domain/use_cases/register_use_case.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required RegisterUseCase registerUseCase})
    : _registerUseCase = registerUseCase,
      super(const RegisterState());

  final RegisterUseCase _registerUseCase;

  Future<void> register() async {
    emit(state.copyWith(status: .inProgress));

    final params = RegisterUseCaseParams(
      fullname: state.fullname,
      email: state.email,
      password: state.password,
      confirmPassword: state.confirmPassword,
    );
    final result = await _registerUseCase(params);

    result.fold(
      (failure) => emit(state.copyWith(status: .failure, failure: failure)),
      (message) => emit(state.copyWith(status: .success, message: message)),
    );
  }

  void fullnameChanged(String? fullname) =>
      emit(state.copyWith(fullname: fullname));

  void emailChanged(String? email) => emit(state.copyWith(email: email));

  void passwordChanged(String? password) =>
      emit(state.copyWith(password: password));

  void confirmPasswordChanged(String? confirmPassword) =>
      emit(state.copyWith(confirmPassword: confirmPassword));

  void toggleObscure() => emit(state.copyWith(isObscure: !state.isObscure));

  void toggleObscureConfirm() =>
      emit(state.copyWith(isObscureConfirm: !state.isObscureConfirm));
}
