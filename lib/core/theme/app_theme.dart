import 'package:flutter/material.dart';

import 'component_themes/filled_button_theme.dart';
import 'component_themes/input_decoration_theme.dart';

final appTheme = ThemeData(
  brightness: .light,

  colorScheme: .fromSeed(
    seedColor: const Color(0xFF1877F2),
    dynamicSchemeVariant: .vibrant,
  ),
  filledButtonTheme: filledButtonTheme,
  inputDecorationTheme: inputDecorationTheme,
  useMaterial3: true,
);
