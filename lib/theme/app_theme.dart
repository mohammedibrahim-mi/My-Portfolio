import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Light Palette ───────────────────────────
  static const Color background    = Color(0xFFF7F9FC);
  static const Color surface       = Color(0xFFEEF3FB);
  static const Color surfaceLight  = Color(0xFFE4EBF8);
  static const Color accent        = Color(0xFF1D4ED8);   // electric blue
  static const Color accentGold    = Color(0xFFD97706);   // amber
  static const Color accentGreen   = Color(0xFF059669);   // emerald
  static const Color accentRose    = Color(0xFFE11D48);   // rose
  static const Color textPrimary   = Color(0xFF0D1B3E);   // deep navy
  static const Color textSecondary = Color(0xFF5A6A8A);   // slate
  static const Color border        = Color(0xFFD8E2F4);
  static const Color cardBg        = Color(0xFFFFFFFF);
  static const Color navBg         = Color(0xFFFAFCFF);

  static ThemeData get theme => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.light(
          primary: accent,
          secondary: accentGold,
          surface: surface,
          background: background,
        ),
        textTheme: GoogleFonts.dmSansTextTheme(
          const TextTheme(
            displayLarge: TextStyle(
              color: textPrimary, fontSize: 72,
              fontWeight: FontWeight.w800, letterSpacing: -2,
            ),
            displayMedium: TextStyle(
              color: textPrimary, fontSize: 48,
              fontWeight: FontWeight.w700, letterSpacing: -1,
            ),
            displaySmall: TextStyle(
              color: textPrimary, fontSize: 36, fontWeight: FontWeight.w700,
            ),
            headlineLarge: TextStyle(
              color: textPrimary, fontSize: 28, fontWeight: FontWeight.w600,
            ),
            headlineMedium: TextStyle(
              color: textPrimary, fontSize: 22, fontWeight: FontWeight.w600,
            ),
            bodyLarge: TextStyle(
              color: textSecondary, fontSize: 16, height: 1.7,
            ),
            bodyMedium: TextStyle(
              color: textSecondary, fontSize: 14, height: 1.6,
            ),
          ),
        ),
      );

  static TextStyle get monoStyle => GoogleFonts.jetBrainsMono(
        color: accent, fontSize: 13, letterSpacing: 0.5,
      );

  static TextStyle get tagStyle => GoogleFonts.dmSans(
        color: accent, fontSize: 12,
        fontWeight: FontWeight.w700, letterSpacing: 1.5,
      );
}
