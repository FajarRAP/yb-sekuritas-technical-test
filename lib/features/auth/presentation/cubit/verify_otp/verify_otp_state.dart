part of 'verify_otp_cubit.dart';

enum VerifyOtpStatus { initial, inProgress, success, failure }

class VerifyOtpState extends Equatable {
  const VerifyOtpState({
    this.status = .initial,
    this.sendStatus = .initial,
    this.countdown = AppConfigs.otpCountdown,
    this.isCountingDown = false,
    this.email = '',
    this.type = '',
    this.otp = '',
    this.message,
    this.failure,
  });

  // Status
  final VerifyOtpStatus status;
  final VerifyOtpStatus sendStatus;

  // State Properties
  final int countdown;
  final bool isCountingDown;
  final String email;
  final String type; // 'registration' or 'password_reset' or else
  final String otp;

  // Success
  final String? message;

  // Failure
  final Failure? failure;

  VerifyOtpState copyWith({
    VerifyOtpStatus? status,
    VerifyOtpStatus? sendStatus,
    int? countdown,
    bool? isCountingDown,
    String? email,
    String? type,
    String? otp,
    String? message,
    Failure? failure,
  }) {
    return VerifyOtpState(
      status: status ?? this.status,
      sendStatus: sendStatus ?? this.sendStatus,
      countdown: countdown ?? this.countdown,
      isCountingDown: isCountingDown ?? this.isCountingDown,
      email: email ?? this.email,
      type: type ?? this.type,
      otp: otp ?? this.otp,
      message: message ?? this.message,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [
    status,
    sendStatus,
    countdown,
    isCountingDown,
    email,
    type,
    otp,
    message,
    failure,
  ];
}
