import 'package:flutter/material.dart';

final filledButtonTheme = FilledButtonThemeData(
  style: FilledButton.styleFrom(
    padding: const .symmetric(horizontal: 24, vertical: 13),
    shape: RoundedRectangleBorder(borderRadius: .circular(6)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: .w600),
  ),
);
