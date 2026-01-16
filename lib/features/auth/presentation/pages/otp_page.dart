import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';
import '../cubit/verify_otp/verify_otp_cubit.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key, required this.email, required this.type});

  final String email;
  final String type; // 'registration' or 'password_reset' or else

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  late final List<FocusNode> _focusNodes;
  late final List<TextEditingController> _textControllers;
  final _otpLength = 8;

  VerifyOtpCubit get _cubit => context.read<VerifyOtpCubit>();
  String get _otp => _textControllers.map((e) => e.text).join();

  @override
  void initState() {
    super.initState();
    context.read<VerifyOtpCubit>()
      ..initialize(email: widget.email, type: widget.type)
      ..sendOtp();

    _focusNodes = List.generate(_otpLength, (index) => FocusNode());
    _textControllers = List.generate(
      _otpLength,
      (index) => TextEditingController(),
    );
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    for (final controller in _textControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submitOtp() {
    if (_otp.length == _otpLength) {
      _focusNodes[_otpLength - 1].unfocus();

      _cubit
        ..otpChanged(_otp)
        ..verifyOtp();
    }
  }

  void _changeField(String value, int index) {
    if (value.length == 1 && index < _otpLength - 1) {
      return _focusNodes[index + 1].requestFocus();
    }

    if (index == _otpLength - 1) {
      return _submitOtp();
    }
  }

  void _handleBackspace(KeyEvent event, int index) {
    if (event is KeyDownEvent && event.logicalKey == .backspace) {
      if (index > 0 && _textControllers[index].text.isEmpty) {
        _focusNodes[index - 1].requestFocus();
        _textControllers[index - 1].clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final otpFields = List.generate(
      _otpLength,
      (index) => Expanded(
        child: KeyboardListener(
          onKeyEvent: (value) => _handleBackspace(value, index),
          focusNode: FocusNode(),
          child: TextFormField(
            onChanged: (value) => _changeField(value, index),
            controller: _textControllers[index],
            decoration: const InputDecoration(
              counterText: '',
              contentPadding: .zero,
            ),
            focusNode: _focusNodes[index],
            maxLength: 1,
            textAlign: .center,
          ),
        ),
      ),
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<VerifyOtpCubit, VerifyOtpState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == .failure) {
              context.showSnackBar(
                backgroundColor: context.colorScheme.error,
                message: state.failure!.message,
              );
            }

            if (state.status == .success) {
              context
                ..showSnackBar(
                  backgroundColor: context.colorScheme.primary,
                  message: state.message!,
                )
                ..goNamed(Routes.news);
            }
          },
        ),
        BlocListener<VerifyOtpCubit, VerifyOtpState>(
          listenWhen: (previous, current) =>
              previous.sendStatus != current.sendStatus,
          listener: (context, state) {
            if (state.sendStatus == .failure) {
              context.showSnackBar(
                backgroundColor: context.colorScheme.error,
                message: state.failure!.message,
              );
            }

            if (state.sendStatus == .success) {
              context.showSnackBar(
                backgroundColor: context.colorScheme.primary,
                message: state.message!,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const .all(24),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Text(
                'OTP Verification',
                style: context.textTheme.headlineLarge?.copyWith(
                  color: context.colorScheme.tertiary,
                  fontWeight: .w700,
                ),
                textAlign: .center,
              ),
              const Gap(8),
              Text(
                'Enter the OTP sent to ${widget.email}',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.tertiary,
                ),
                textAlign: .center,
              ),
              const Gap(20),
              Row(spacing: 16, children: otpFields.sublist(0, _otpLength ~/ 2)),
              const Gap(12),
              Row(
                spacing: 16,
                children: otpFields.sublist(_otpLength ~/ 2, _otpLength),
              ),
              const Gap(24),
              BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
                builder: (context, state) {
                  if (state.isCountingDown) {
                    return Text.rich(
                      TextSpan(
                        text: 'Resend code in ',
                        children: [
                          TextSpan(
                            text: '${state.countdown} seconds',
                            style: TextStyle(color: context.colorScheme.error),
                          ),
                        ],
                      ),
                      textAlign: .center,
                    );
                  }

                  return Text.rich(
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = context.read<VerifyOtpCubit>().sendOtp,
                      text: 'Resend code',
                    ),
                    style: TextStyle(color: context.colorScheme.primary),
                    textAlign: .center,
                  );
                },
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: .centerDocked,
        floatingActionButton: const _FAB(),
      ),
    );
  }
}

class _FAB extends StatelessWidget {
  const _FAB();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const .symmetric(horizontal: 24, vertical: 16),
      width: .infinity,
      child: FilledButton(onPressed: () {}, child: const Text('Verify')),
    );
  }
}
