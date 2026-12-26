import 'package:flutter/material.dart';

/// Core visual identity constants for Youssef Borcheni's portfolio.
class AppColors {
  AppColors._();

  static const Color bg = Color(0xFF080808); // Deep black
  static const Color surface = Color(0xFF151515); // Charcoal
  static const Color surfaceElevated = Color(0xFF1D1D1C);
  static const Color textPrimary = Color(0xFFF2F0EA); // Off-white
  static const Color textSecondary = Color(0xFF9C9A93);
  static const Color textMuted = Color(0xFF666560);
  static const Color accent = Color(0xFFC6FF3D); // Electric lime
  static const Color border = Color(0xFF262624);
  static const Color metallic = Color(0xFF8E8E8A);
  static const Color danger = Color(0xFFFF4D4D);
}

class AppTheme {
  AppTheme._();

  static const String displayFont = 'Syne';
  static const String headingFont = 'Space Grotesk';
  static const String bodyFont = 'Inter';
  static const String monoFont = 'JetBrains Mono';

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bg,
      canvasColor: AppColors.bg,
      primaryColor: AppColors.accent,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.textPrimary,
        surface: AppColors.surface,
        onPrimary: AppColors.bg,
        onSecondary: AppColors.bg,
        onSurface: AppColors.textPrimary,
      ),
      fontFamily: bodyFont,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: displayFont,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          letterSpacing: -2.0,
          height: 0.92,
        ),
        displayMedium: TextStyle(
          fontFamily: displayFont,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -1.4,
          height: 0.98,
        ),
        headlineLarge: TextStyle(
          fontFamily: headingFont,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.8,
        ),
        headlineMedium: TextStyle(
          fontFamily: headingFont,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(
          fontFamily: headingFont,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontFamily: bodyFont,
          fontSize: 16,
          height: 1.65,
          color: AppColors.textSecondary,
        ),
        bodyMedium: TextStyle(
          fontFamily: bodyFont,
          fontSize: 14,
          height: 1.6,
          color: AppColors.textSecondary,
        ),
        labelLarge: TextStyle(
          fontFamily: monoFont,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.6,
          color: AppColors.textPrimary,
        ),
        labelSmall: TextStyle(
          fontFamily: monoFont,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.4,
          color: AppColors.textMuted,
        ),
      ),
      dividerColor: AppColors.border,
      splashColor: AppColors.accent.withValues(alpha: 0.12),
      highlightColor: AppColors.accent.withValues(alpha: 0.06),
    );
  }
}
