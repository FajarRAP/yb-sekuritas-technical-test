import 'package:flutter/material.dart';

import 'color_schemes.dart';
import 'component_themes/filled_button_theme.dart';
import 'component_themes/input_decoration_theme.dart';
import 'component_themes/outlined_button_theme.dart';

final appTheme = ThemeData(
  brightness: .light,
  colorScheme: colorScheme,
  filledButtonTheme: filledButtonTheme,
  outlinedButtonTheme: outlinedButtonTheme,
  inputDecorationTheme: inputDecorationTheme,
  useMaterial3: true,
);
