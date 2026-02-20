import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color background = Color(0xFFF7F7F7);
  static const Color primary = Color(0xFF1D3557);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF8A8A8A);
  static const Color textHint = Color(0xFFA7A6A6);
  static const Color accentRed = Color(0xFFE63946);
  static const Color border = Color(0xFF1D3557);
  static const Color white = Colors.white;

  // Text Styles
  static const TextStyle heading1 = TextStyle(
    fontFamily: 'Ray',
    fontWeight: FontWeight.w900,
    fontSize: 24,
    height: 20 / 24,
    color: textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: 'Ray',
    fontWeight: FontWeight.w800,
    fontSize: 18,
    height: 24 / 18,
    color: textPrimary,
  );

  static const TextStyle bodyBold = TextStyle(
    fontFamily: 'Ray',
    fontWeight: FontWeight.w700,
    fontSize: 14,
    height: 20 / 16,
    color: textSecondary,
  );

  static const TextStyle hintText = TextStyle(
    fontFamily: 'Ray',
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 24 / 16,
    color: textHint,
  );

  static const TextStyle buttonText = TextStyle(
    fontFamily: 'Ray',
    fontWeight: FontWeight.w700,
    fontSize: 20,
    height: 32 / 20,
    color: white,
  );

  static const TextStyle footerText = TextStyle(
    fontFamily: 'Vazirmatn',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 22 / 14,
    color: textPrimary,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        surface: background,
      ),
      // We can also define global text themes here if needed
    );
  }
}
