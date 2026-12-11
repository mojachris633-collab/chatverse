import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFF25D366);
  static const Color secondary = Color(0xFF1877F2);
  static const Color accent = Color(0xFF6C5CE7);
  static const Color dark = Color(0xFF1A1A2E);
  static const Color card = Color(0xFF16213E);
  static const Color pink = Color(0xFFE84393);
  static const Color orange = Color(0xFFFF7675);
}

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.dark,
    fontFamily: GoogleFonts.poppins().fontFamily,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.card,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ),
  );
}
