import 'package:flutter/material.dart';

import '../../errors/failure.dart';
import '../../utils/extensions.dart';

class RenderError extends StatelessWidget {
  const RenderError({super.key, this.failure, this.message});

  final Failure? failure;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 40),
      child: Center(
        child: Text(
          failure?.message ?? message ?? 'Unkown error',
          style: context.textTheme.bodyLarge,
          textAlign: .center,
        ),
      ),
    );
  }
}
