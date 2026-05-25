import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DeepGuardTheme {
  // --- DARK THEME COLOR TOKENS ---
  static const Color darkBackground = Color(0xFF0B1326);
  static const Color darkSurface = Color(0xFF0B1326);
  static const Color darkCardContainer = Color(0xFF171F33);
  static const Color darkCardHigh = Color(0xFF222A3D);
  static const Color darkCardHighest = Color(0xFF2D3449);
  
  static const Color darkPrimary = Color(0xFFC3F5FF);
  static const Color darkPrimaryAccent = Color(0xFF00DAF3);
  static const Color darkPrimaryContainer = Color(0xFF00626E);
  
  static const Color darkSecondary = Color(0xFF4EDEA3);
  static const Color darkSecondaryAccent = Color(0xFF6FFBBE);
  static const Color darkSecondaryContainer = Color(0xFF003F2A);
  
  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkErrorContainer = Color(0xFF93000A);
  
  static const Color darkOnBackground = Color(0xFFDAE2FD);
  static const Color darkOnSurface = Color(0xFFDAE2FD);
  static const Color darkOnSurfaceVariant = Color(0xFFBAC9CC);

  // --- LIGHT THEME COLOR TOKENS ---
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCardContainer = Color(0xFFEDEEEF);
  static const Color lightCardHigh = Color(0xFFE7E8E9);
  static const Color lightCardHighest = Color(0xFFE1E3E4);
  
  static const Color lightPrimary = Color(0xFF003EC7);
  static const Color lightPrimaryAccent = Color(0xFF0052FF);
  static const Color lightPrimaryContainer = Color(0xFFDFE3FF);
  
  static const Color lightSecondary = Color(0xFF705D00);
  static const Color lightSecondaryAccent = Color(0xFFFFE170);
  static const Color lightSecondaryContainer = Color(0xFFFDD400);
  
  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightErrorContainer = Color(0xFFFFDAD6);
  
  static const Color lightOnBackground = Color(0xFF191C1D);
  static const Color lightOnSurface = Color(0xFF191C1D);
  static const Color lightOnSurfaceVariant = Color(0xFF434656);

  // --- DARK THEME DATA ---
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      primaryColor: darkPrimaryAccent,
      cardColor: darkCardContainer,
      colorScheme: const ColorScheme.dark(
        background: darkBackground,
        surface: darkSurface,
        primary: darkPrimaryAccent,
        primaryContainer: darkPrimaryContainer,
        secondary: darkSecondary,
        secondaryContainer: darkSecondaryContainer,
        error: darkError,
        errorContainer: darkErrorContainer,
        onBackground: darkOnBackground,
        onSurface: darkOnSurface,
        onSurfaceVariant: darkOnSurfaceVariant,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.02,
          color: darkOnSurface,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: darkPrimaryAccent,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: darkOnSurface,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: darkOnSurface,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: darkOnSurface,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: darkOnSurfaceVariant,
        ),
        labelLarge: GoogleFonts.geist(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
          color: darkOnSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkPrimaryAccent,
          foregroundColor: darkBackground,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.geist(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.05,
          ),
        ),
      ),
    );
  }

  // --- LIGHT THEME DATA ---
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBackground,
      primaryColor: lightPrimaryAccent,
      cardColor: lightSurface,
      colorScheme: const ColorScheme.light(
        background: lightBackground,
        surface: lightSurface,
        primary: lightPrimaryAccent,
        primaryContainer: lightPrimaryContainer,
        secondary: lightSecondary,
        secondaryContainer: lightSecondaryContainer,
        error: lightError,
        errorContainer: lightErrorContainer,
        onBackground: lightOnBackground,
        onSurface: lightOnSurface,
        onSurfaceVariant: lightOnSurfaceVariant,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.hankenGrotesk(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.02,
          color: lightOnSurface,
        ),
        headlineLarge: GoogleFonts.hankenGrotesk(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: lightPrimaryAccent,
        ),
        headlineMedium: GoogleFonts.hankenGrotesk(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: lightOnSurface,
        ),
        titleLarge: GoogleFonts.hankenGrotesk(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: lightOnSurface,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: lightOnSurface,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: lightOnSurfaceVariant,
        ),
        labelLarge: GoogleFonts.geist(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.05,
          color: lightOnSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightPrimaryAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.geist(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.05,
          ),
        ),
      ),
    );
  }
}
