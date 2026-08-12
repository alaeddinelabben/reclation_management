import 'package:flutter/material.dart';

class AppTheme {
  static const orangeBrand = Color(0xFFFF7900);

  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: orangeBrand,
      primary: orangeBrand,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: orangeBrand,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
    ),
    chipTheme: ChipThemeData(
      labelStyle: const TextStyle(color: Colors.black87),
    ),
  );
}
