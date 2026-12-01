import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color seed = Color(0xFF2E7D32);

  static final ColorScheme _scheme = ColorScheme.fromSeed(seedColor: seed);

  static final ThemeData lightTheme = ThemeData(
    colorScheme: _scheme,
    appBarTheme: AppBarTheme(
      backgroundColor: _scheme.primary,
      foregroundColor: _scheme.onPrimary,
      centerTitle: true,
    ),
  );
}
