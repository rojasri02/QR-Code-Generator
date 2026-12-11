
import 'package:flutter/material.dart';

class AppTheme {
  static const Color lavender = Color(0xFFCDB9F4);
  static const Color babyPink = Color(0xFFF7C8DC);
  static const Color softCream = Color(0xFFFFF8F1);
  static const Color lilac = Color(0xFFE9DDFB);
  static const Color pastelBlue = Color(0xFFD9EAF7);
  static const Color deepPlum = Color(0xFF49345E);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: softCream,
    fontFamily: 'Roboto',
    colorScheme: ColorScheme.fromSeed(
      seedColor: lavender,
      primary: deepPlum,
      secondary: babyPink,
      surface: softCream,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: softCream,
      foregroundColor: deepPlum,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: deepPlum,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    ),
  );
}
