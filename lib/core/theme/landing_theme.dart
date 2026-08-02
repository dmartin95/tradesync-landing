import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'landing_colors.dart';

abstract final class LandingTheme {
  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: LandingColors.accent,
        primary: LandingColors.accent,
        secondary: LandingColors.highlight,
        surface: LandingColors.cardWhite,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: LandingColors.background,
    );

    final inter = GoogleFonts.interTextTheme(base.textTheme);

    return base.copyWith(
      textTheme: inter.copyWith(
        displayLarge: inter.displayLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: LandingColors.textPrimary,
          letterSpacing: -1.5,
        ),
        displayMedium: inter.displayMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: LandingColors.textPrimary,
          letterSpacing: -1.0,
        ),
        displaySmall: inter.displaySmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: LandingColors.textPrimary,
          letterSpacing: -0.5,
        ),
        headlineLarge: inter.headlineLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: LandingColors.textPrimary,
        ),
        headlineMedium: inter.headlineMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: LandingColors.textPrimary,
        ),
        bodyLarge: inter.bodyLarge?.copyWith(
          color: LandingColors.textSecondary,
          height: 1.7,
        ),
        bodyMedium: inter.bodyMedium?.copyWith(
          color: LandingColors.textSecondary,
          height: 1.6,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: LandingColors.accent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: LandingColors.accent,
          side: const BorderSide(color: LandingColors.accent, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: LandingColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: LandingColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: LandingColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: LandingColors.accent, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      cardTheme: CardTheme(
        color: LandingColors.cardWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: LandingColors.divider),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerColor: LandingColors.divider,
    );
  }
}
