import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/required_field_label.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validator.dart';
import '../cubit/login/login_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  LoginCubit get _cubit => context.read<LoginCubit>();

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    _cubit.login();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.status == .failure) {
          context.showSnackBar(
            message: state.failure!.message,
            backgroundColor: context.colorScheme.error,
          );
        }

        if (state.status == .success) {
          context
            ..showSnackBar(
              message: state.message!,
              backgroundColor: context.colorScheme.primary,
            )
            ..pushNamed(
              Routes.otp,
              extra: {'email': _emailController.text, 'type': 'login'},
            );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const .all(24),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Hello',
                      children: [
                        TextSpan(
                          text: '\nAgain!',
                          style: TextStyle(color: context.colorScheme.primary),
                        ),
                      ],
                    ),
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(4),
                  Text(
                    'Welcome back you\'ve been missed',
                    style: context.textTheme.titleLarge?.copyWith(
                      color: context.colorScheme.tertiary,
                    ),
                  ),
                  const Gap(48),
                  const RequiredFieldLabel(label: 'Email'),
                  const Gap(4),
                  TextFormField(
                    onChanged: _cubit.emailChanged,
                    autovalidateMode: .onUserInteraction,
                    controller: _emailController,
                    keyboardType: .emailAddress,
                    textInputAction: .next,
                    validator: Validator.email,
                  ),
                  const Gap(16),
                  const RequiredFieldLabel(label: 'Password'),
                  const Gap(4),
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      final isObscure = state.isObscure;

                      return TextFormField(
                        onFieldSubmitted: (value) => _submit(),
                        onChanged: _cubit.passwordChanged,
                        autovalidateMode: .onUserInteraction,
                        controller: _passwordController,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: _cubit.toggleObscure,
                            icon: Icon(
                              isObscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        obscureText: isObscure,
                        textInputAction: .send,
                        validator: Validator.password,
                      );
                    },
                  ),
                  const Gap(16),
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      final onPressed = switch (state.status) {
                        .inProgress => null,
                        _ => _submit,
                      };

                      return FilledButton(
                        onPressed: onPressed,
                        child: const Text('Login'),
                      );
                    },
                  ),
                  const Gap(16),
                  Text.rich(
                    TextSpan(
                      text: 'don\'t have an account? ',
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => context.pushNamed(Routes.register),
                          text: 'Sign Up',
                          style: TextStyle(
                            color: context.colorScheme.primary,
                            fontWeight: .w600,
                          ),
                        ),
                      ],
                    ),
                    style: context.textTheme.bodyMedium,
                    textAlign: .center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
