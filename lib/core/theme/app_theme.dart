import 'package:flutter/material.dart';

/// Core visual identity constants — DaVinci Resolve inspired studio theme.
class AppColors {
  AppColors._();

  static const Color bg = Color(0xFF141417); // Resolve timeline canvas
  static const Color surface = Color(0xFF1F1F24); // Resolve panel grey
  static const Color surfaceElevated = Color(0xFF282830); // Active track / node
  static const Color textPrimary = Color(0xFFF0F0F2); // Clean studio white
  static const Color textSecondary = Color(0xFFA0A0AC); // Muted panel label
  static const Color textMuted = Color(0xFF6E6E7A); // Subtle timecode grey
  static const Color accent = Color(0xFFFF4D42); // DaVinci playhead red
  static const Color border = Color(0xFF32323B); // Crisp 1px panel divider
  static const Color metallic = Color(0xFF8E929B); // Cool slate metallic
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
