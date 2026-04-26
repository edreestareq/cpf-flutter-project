import 'package:flutter/material.dart';

class TripMateTheme {
  static const Color primary = Color(0xFFF5A623); // Orange/Amber
  static const Color dark = Color(0xFF1A1A2E);
  static const Color textDark = Color(0xFF2D2D2D);
  static const Color textMuted = Color(0xFF8A8A8A);
  static const Color surface = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  static final ThemeData light = ThemeData(
    fontFamily: 'SF Pro Display',
    scaffoldBackgroundColor: white,
    colorScheme: const ColorScheme.light(primary: primary, surface: surface),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF2F2F2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
    ),
  );
}
