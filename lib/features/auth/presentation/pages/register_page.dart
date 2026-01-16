import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/required_field_label.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validator.dart';
import '../cubit/register/register_cubit.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _fullnameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  RegisterCubit get _cubit => context.read<RegisterCubit>();

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _fullnameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _fullnameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    _cubit.register();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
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
            ..goNamed(Routes.login);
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
                  Text(
                    'Hello!',
                    style: context.textTheme.displayLarge?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Signup to get Started',
                    style: context.textTheme.titleLarge?.copyWith(
                      color: context.colorScheme.tertiary,
                    ),
                  ),
                  const Gap(48),
                  const RequiredFieldLabel(label: 'Fullname'),
                  const Gap(4),
                  TextFormField(
                    onChanged: _cubit.fullnameChanged,
                    autovalidateMode: .onUserInteraction,
                    controller: _fullnameController,
                    keyboardType: .name,
                    textInputAction: .next,
                    validator: (value) =>
                        Validator.required(value, fieldName: 'Fullname'),
                  ),
                  const Gap(16),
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
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      final isObscure = state.isObscure;

                      return TextFormField(
                        onChanged: _cubit.passwordChanged,
                        autovalidateMode: .onUserInteraction,
                        controller: _passwordController,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: _cubit.toggleObscure,
                            icon: Icon(
                              isObscure
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                        keyboardType: .visiblePassword,
                        obscureText: isObscure,
                        textInputAction: .next,
                        validator: Validator.password,
                      );
                    },
                  ),
                  const Gap(16),
                  const RequiredFieldLabel(label: 'Confirm Password'),
                  const Gap(4),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      final isObscure = state.isObscureConfirm;

                      return TextFormField(
                        onFieldSubmitted: (value) => _submit(),
                        onChanged: _cubit.confirmPasswordChanged,
                        autovalidateMode: .onUserInteraction,
                        controller: _confirmPasswordController,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: _cubit.toggleObscureConfirm,
                            icon: Icon(
                              isObscure
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                        keyboardType: .visiblePassword,
                        obscureText: isObscure,
                        textInputAction: .send,

                        validator: (value) => Validator.confirmPassword(
                          value,
                          _passwordController.text,
                        ),
                      );
                    },
                  ),
                  const Gap(16),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      final onPressed = switch (state.status) {
                        .inProgress => null,
                        _ => _submit,
                      };

                      return FilledButton(
                        onPressed: onPressed,
                        child: const Text('Register'),
                      );
                    },
                  ),
                  const Gap(16),
                  Text.rich(
                    TextSpan(
                      text: 'Already have an account? ',
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => context.goNamed(Routes.login),
                          text: 'Login',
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
