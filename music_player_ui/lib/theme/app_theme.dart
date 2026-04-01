import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF09090B); // Deep black
  static const Color surface = Color(0xFF18181B); // Zinc 900
  static const Color surfaceHighlight = Color(0xFF27272A); // Zinc 800
  
  static const Color primary = Color(0xFF8B5CF6); // Violet 500
  static const Color primaryGlow = Color(0xFF7C3AED); // Violet 600
  
  static const Color accent = Color(0xFFEC4899); // Pink 500
  
  static const Color textPrimary = Color(0xFFFAFAFA); // Zinc 50
  static const Color textSecondary = Color(0xFFA1A1AA); // Zinc 400
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      useMaterial3: true,
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        background: AppColors.background,
      ),
    );
  }
}
