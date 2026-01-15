import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar({
    required String message,
    Color? backgroundColor,
  }) => ScaffoldMessenger.of(this).showSnackBar(
    SnackBar(
      key: UniqueKey(),
      backgroundColor: backgroundColor,
      content: Text(message),
    ),
  );
}
