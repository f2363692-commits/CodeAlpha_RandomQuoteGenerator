import 'package:flutter/material.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';

/// Editorial color palette and typography infrastructure for Quotely.
///
/// Designed for comfortable long-form reading in Arabic (RTL), English (LTR),
/// and Hindi (LTR) without requiring network-fetched font downloads.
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
    final isHindi = languageCode == 'hi';
    const q = QuotelyColors.light;
    const colorScheme = ColorScheme.light(
      primary: lightPrimary,
      onPrimary: Color(0xFFF9F6F0),
      secondary: lightAccent,
      onSecondary: Color(0xFFFFFFFF),
      surface: lightSurface,
      onSurface: lightTextPrimary,
      surfaceContainerHighest: lightSurfaceVariant,
      outline: lightBorder,
    );

    return _buildTheme(
      brightness: Brightness.light,
      colorScheme: colorScheme,
      q: q,
      isArabic: isArabic,
      isHindi: isHindi,
    );
  }

  static ThemeData dark({String languageCode = 'en'}) {
    final isArabic = languageCode == 'ar';
    final isHindi = languageCode == 'hi';
    const q = QuotelyColors.dark;
    const colorScheme = ColorScheme.dark(
      primary: darkPrimary,
      onPrimary: Color(0xFF16130D),
      secondary: darkAccent,
      onSecondary: Color(0xFF0E1616),
      surface: darkSurface,
      onSurface: darkTextPrimary,
      surfaceContainerHighest: darkSurfaceVariant,
      outline: darkBorder,
    );

    return _buildTheme(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      q: q,
      isArabic: isArabic,
      isHindi: isHindi,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required QuotelyColors q,
    required bool isArabic,
    required bool isHindi,
  }) {
    final textTheme = _buildTextTheme(
      primaryColor: q.textPrimary,
      secondaryColor: q.textSecondary,
      isArabic: isArabic,
      isHindi: isHindi,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      extensions: [q],
      scaffoldBackgroundColor: q.background,
      dividerColor: q.border,
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: q.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.cardRadius),
          side: BorderSide(color: q.border, width: 1),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: q.background,
        foregroundColor: q.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: q.textPrimary,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: q.surface,
        elevation: 0,
        height: 68,
        indicatorColor: q.primary.withValues(alpha: 0.16),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.pillRadius),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? q.primary : q.textSecondary,
            size: 24,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? q.primary : q.textSecondary,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: q.surface,
        indicatorColor: q.primary.withValues(alpha: 0.16),
        selectedIconTheme: IconThemeData(color: q.primary, size: 24),
        unselectedIconTheme: IconThemeData(color: q.textSecondary, size: 22),
        selectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: q.primary,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: q.textSecondary,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: q.surfaceElevated,
        selectedColor: q.primary.withValues(alpha: 0.18),
        disabledColor: q.surfaceElevated.withValues(alpha: 0.5),
        side: BorderSide(color: q.border, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.pillRadius),
        ),
        labelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: q.textPrimary,
        ),
        secondaryLabelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: q.primary,
        ),
        checkmarkColor: q.primary,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return q.primary.withValues(alpha: 0.16);
            }
            return q.surface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return q.primary;
            }
            return q.textSecondary;
          }),
          side: WidgetStatePropertyAll(BorderSide(color: q.border)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(QuotelySpacing.innerRadius),
            ),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: q.card,
        hintStyle: TextStyle(color: q.textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: QuotelySpacing.lg,
          vertical: QuotelySpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.cardRadius),
          borderSide: BorderSide(color: q.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.cardRadius),
          borderSide: BorderSide(color: q.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.cardRadius),
          borderSide: BorderSide(color: q.primary, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: q.surfaceElevated,
        contentTextStyle: TextStyle(
          color: q.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: q.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QuotelySpacing.innerRadius),
          side: BorderSide(color: q.border),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: q.surface,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme({
    required Color primaryColor,
    required Color secondaryColor,
    required bool isArabic,
    required bool isHindi,
  }) {
    final quoteHeight = isArabic ? 1.85 : (isHindi ? 1.72 : 1.55);
    final bodyHeight = isArabic ? 1.7 : (isHindi ? 1.6 : 1.45);
    final letterSpacingDisplay = (isArabic || isHindi) ? 0.0 : -0.3;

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
        letterSpacing: (isArabic || isHindi) ? 0.0 : 0.2,
        color: primaryColor,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: (isArabic || isHindi) ? 0.0 : 0.4,
        color: secondaryColor,
      ),
    );
  }
}
