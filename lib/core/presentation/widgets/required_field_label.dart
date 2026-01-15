import 'package:flutter/material.dart';

import '../../utils/extensions.dart';

class RequiredFieldLabel extends StatelessWidget {
  const RequiredFieldLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: label,
        children: [
          TextSpan(
            text: '*',
            style: TextStyle(color: context.colorScheme.error),
          ),
        ],
      ),
    );
  }
}
