import 'package:flutter/material.dart';

/// Editorial color palette and typography infrastructure for Quotely.
///
/// Designed for comfortable long-form reading in both Arabic (RTL) and
/// English (LTR) without requiring network-fetched font downloads.
class AppTheme {
  AppTheme._();

  // Editorial Light Palette (Warm Parchment & Deep Ink)
  static const Color lightBackground = Color(0xFFF9F6F0);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1ECE1);
  static const Color lightPrimary = Color(0xFF1F3A3D);
  static const Color lightAccent = Color(0xFFB38642);
  static const Color lightTextPrimary = Color(0xFF1B1917);
  static const Color lightTextSecondary = Color(0xFF5C564E);
  static const Color lightBorder = Color(0xFFE4DDD0);

  // Editorial Dark Palette (Deep Obsidian & Warm Gold)
  static const Color darkBackground = Color(0xFF111315);
  static const Color darkSurface = Color(0xFF1A1D21);
  static const Color darkSurfaceVariant = Color(0xFF23272D);
  static const Color darkPrimary = Color(0xFFD6AD60);
  static const Color darkAccent = Color(0xFF6B9E9B);
  static const Color darkTextPrimary = Color(0xFFF4F1EA);
  static const Color darkTextSecondary = Color(0xFFA8A297);
  static const Color darkBorder = Color(0xFF2C3138);

  static ThemeData light({String languageCode = 'en'}) {
    final isArabic = languageCode == 'ar';
    final colorScheme = const ColorScheme.light(
      primary: lightPrimary,
      onPrimary: Color(0xFFF9F6F0),
      secondary: lightAccent,
      onSecondary: Color(0xFFFFFFFF),
      surface: lightSurface,
      onSurface: lightTextPrimary,
      surfaceContainerHighest: lightSurfaceVariant,
      outline: lightBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: lightBackground,
      dividerColor: lightBorder,
      textTheme: _buildTextTheme(
        primaryColor: lightTextPrimary,
        secondaryColor: lightTextSecondary,
        isArabic: isArabic,
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: lightBorder, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBackground,
        foregroundColor: lightTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
    );
  }

  static ThemeData dark({String languageCode = 'en'}) {
    final isArabic = languageCode == 'ar';
    final colorScheme = const ColorScheme.dark(
      primary: darkPrimary,
      onPrimary: Color(0xFF16130D),
      secondary: darkAccent,
      onSecondary: Color(0xFF0E1616),
      surface: darkSurface,
      onSurface: darkTextPrimary,
      surfaceContainerHighest: darkSurfaceVariant,
      outline: darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBackground,
      dividerColor: darkBorder,
      textTheme: _buildTextTheme(
        primaryColor: darkTextPrimary,
        secondaryColor: darkTextSecondary,
        isArabic: isArabic,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: darkBorder, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
    );
  }

  static TextTheme _buildTextTheme({
    required Color primaryColor,
    required Color secondaryColor,
    required bool isArabic,
  }) {
    final quoteHeight = isArabic ? 1.85 : 1.55;
    final bodyHeight = isArabic ? 1.7 : 1.45;
    final letterSpacingDisplay = isArabic ? 0.0 : -0.3;

    return TextTheme(
      headlineLarge: TextStyle(
        fontSize: isArabic ? 28 : 26,
        fontWeight: FontWeight.w700,
        height: quoteHeight,
        letterSpacing: letterSpacingDisplay,
        color: primaryColor,
      ),
      headlineMedium: TextStyle(
        fontSize: isArabic ? 24 : 22,
        fontWeight: FontWeight.w600,
        height: quoteHeight,
        letterSpacing: letterSpacingDisplay,
        color: primaryColor,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: bodyHeight,
        color: primaryColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: bodyHeight,
        color: primaryColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: bodyHeight,
        color: primaryColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: bodyHeight,
        color: secondaryColor,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: isArabic ? 0.0 : 0.2,
        color: primaryColor,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: isArabic ? 0.0 : 0.4,
        color: secondaryColor,
      ),
    );
  }
}
