import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/required_field_label.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: .stretch,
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
              TextFormField(),
              const Gap(16),
              const RequiredFieldLabel(label: 'Password'),
              const Gap(4),
              TextFormField(),
              const Gap(16),
              FilledButton(onPressed: () {}, child: const Text('Login')),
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
    );
  }
}
