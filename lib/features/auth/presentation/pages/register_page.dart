import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/required_field_label.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .all(24),
          child: Column(
            crossAxisAlignment: .stretch,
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
              TextFormField(),
              const Gap(16),
              const RequiredFieldLabel(label: 'Email'),
              const Gap(4),
              TextFormField(),
              const Gap(16),
              const RequiredFieldLabel(label: 'Password'),
              const Gap(4),
              TextFormField(),
              const Gap(16),
              const RequiredFieldLabel(label: 'Confirm Password'),
              const Gap(4),
              TextFormField(),
              const Gap(16),
              FilledButton(onPressed: () {}, child: const Text('Register')),
              const Gap(16),
              Text.rich(
                TextSpan(
                  text: 'Already have an account? ',
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => context.pushNamed(Routes.login),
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
    );
  }
}
