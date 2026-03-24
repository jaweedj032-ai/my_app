// lib/src/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    colorSchemeSeed: const Color(0xFF6750A4),
    brightness: Brightness.light,
    useMaterial3: true,
  );

  static final dark = ThemeData(
    colorSchemeSeed: const Color(0xFF6750A4),
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}
