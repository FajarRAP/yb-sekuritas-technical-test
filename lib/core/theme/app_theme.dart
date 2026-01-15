import 'package:flutter/material.dart';

import 'component_themes/input_decoration_theme.dart';

final appTheme = ThemeData(
  brightness: .light,
  
  colorScheme: .fromSeed(
    seedColor: const Color(0xFF1877F2),
    dynamicSchemeVariant: .vibrant,
  ),
  inputDecorationTheme: inputDecorationTheme,
  useMaterial3: true,
);
