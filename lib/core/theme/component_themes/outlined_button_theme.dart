import 'package:flutter/material.dart';

import '../color_schemes.dart';

final outlinedButtonTheme = OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    padding: const .symmetric(horizontal: 24, vertical: 13),
    shape: RoundedRectangleBorder(borderRadius: .circular(6)),
    side: BorderSide(color: colorScheme.primary),
    textStyle: const TextStyle(fontSize: 16, fontWeight: .w600),
  ),
);
