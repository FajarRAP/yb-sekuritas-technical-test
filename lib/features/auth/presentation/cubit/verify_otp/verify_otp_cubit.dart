import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../common/constants/app_configs.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/usecase/use_case.dart';
import '../../../domain/use_cases/send_otp_use_case.dart';
import '../../../domain/use_cases/verify_otp_use_case.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit({
    required SendOtpUseCase sendOtpUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
  }) : _sendOtpUseCase = sendOtpUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       super(const VerifyOtpState());

  final SendOtpUseCase _sendOtpUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  Timer? _timer;

  void initialize({required String email, required String type}) {
    emit(state.copyWith(email: email, type: type));
  }

  Future<void> sendOtp() async {
    startCountdown();

    emit(state.copyWith(sendStatus: .inProgress));

    final params = SendOtpUseCaseParams(email: state.email, type: state.type);
    final result = await _sendOtpUseCase(params);

    result.fold(
      (failure) => emit(state.copyWith(sendStatus: .failure, failure: failure)),
      (message) => emit(state.copyWith(sendStatus: .success, message: message)),
    );
  }

  Future<void> verifyOtp() async {
    emit(state.copyWith(status: .inProgress));

    final type = state.type;

    // more case can be handled here
    switch (type) {
      case 'login':
        final params = VerifyOtpUseCaseParams(
          email: state.email,
          type: state.type,
          otp: state.otp,
        );
        final result = await _verifyOtpUseCase(params);

        result.fold(
          (failure) => emit(state.copyWith(status: .failure, failure: failure)),
          (message) => emit(state.copyWith(status: .success, message: message)),
        );
        break;
      default:
    }
  }

  void startCountdown() {
    _timer?.cancel();

    emit(
      state.copyWith(countdown: AppConfigs.otpCountdown, isCountingDown: true),
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final secondsLeft = state.countdown - 1;

      tickCountdown(secondsLeft);
    });
  }

  void tickCountdown(int secondsLeft) {
    if (secondsLeft > 0) {
      emit(state.copyWith(countdown: secondsLeft));
    } else {
      _timer?.cancel();
      emit(state.copyWith(isCountingDown: false));
    }
  }

  void otpChanged(String? otp) => emit(state.copyWith(otp: otp));

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
