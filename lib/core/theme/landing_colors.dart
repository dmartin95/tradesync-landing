import 'package:flutter/material.dart';

abstract final class LandingColors {
  static const Color primary = Color(0xFF0F172A);
  static const Color accent = Color(0xFF2563EB);
  static const Color highlight = Color(0xFF06B6D4);
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color success = Color(0xFF10B981);
  static const Color gradientStart = Color(0xFF1E40AF);
  static const Color gradientEnd = Color(0xFF0891B2);
  static const Color divider = Color(0xFFE2E8F0);
  static const Color surfaceLight = Color(0xFFF1F5F9);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF1E3A8A), Color(0xFF0369A1)],
    stops: [0.0, 0.5, 1.0],
  );
}
