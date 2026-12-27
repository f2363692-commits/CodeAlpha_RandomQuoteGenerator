import 'package:flutter/material.dart';

/// Unified spacing, concentric radius scale (4, 8, 12, 16, 24, 32), and
/// responsive breakpoints for Quotely.
class QuotelySpacing {
  const QuotelySpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const double cardRadius = 22;
  static const double innerRadius = 14;
  static const double chipRadius = 12;
  static const double pillRadius = 999;

  static const double tabletBreakpoint = 840;
  static const double compactBreakpoint = 380;
}

/// Reduced-motion-safe animation timings & curves.
class QuotelyMotion {
  const QuotelyMotion._();

  static const Duration fast = Duration(milliseconds: 160);
  static const Duration normal = Duration(milliseconds: 240);
  static const Curve curve = Curves.easeOutCubic;

  /// Returns [Duration.zero] when the OS/user requests reduced motion.
  static Duration of(BuildContext context, [Duration base = normal]) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : base;
  }
}

/// Semantic color tokens exposed via `Theme.of(context).extension<QuotelyColors>()!`.
@immutable
class QuotelyColors extends ThemeExtension<QuotelyColors> {
  const QuotelyColors({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.card,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    Color? surfaceElevated,
  }) : surfaceElevated = surfaceElevated ?? surface;

  final Color primary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color card;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;

  static const light = QuotelyColors(
    primary: Color(0xFF1F3A3D),
    secondary: Color(0xFFB38642),
    background: Color(0xFFF9F6F0),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF3EEE4),
    card: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF1B1917),
    textSecondary: Color(0xFF5C564E),
    border: Color(0xFFE4DDD0),
    success: Color(0xFF2E7D32),
    warning: Color(0xFFC77700),
    error: Color(0xFFC62828),
  );

  static const dark = QuotelyColors(
    primary: Color(0xFFD6AD60),
    secondary: Color(0xFF6B9E9B),
    background: Color(0xFF111315),
    surface: Color(0xFF1A1D21),
    surfaceElevated: Color(0xFF232830),
    card: Color(0xFF1E2228),
    textPrimary: Color(0xFFF4F1EA),
    textSecondary: Color(0xFFA8A297),
    border: Color(0xFF2E343C),
    success: Color(0xFF66BB6A),
    warning: Color(0xFFFFB74D),
    error: Color(0xFFEF5350),
  );

  @override
  QuotelyColors copyWith({
    Color? primary,
    Color? secondary,
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? card,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? success,
    Color? warning,
    Color? error,
  }) {
    return QuotelyColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      card: card ?? this.card,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
    );
  }

  @override
  QuotelyColors lerp(covariant ThemeExtension<QuotelyColors>? other, double t) {
    if (other is! QuotelyColors) return this;
    return QuotelyColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      card: Color.lerp(card, other.card, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

extension QuotelyThemeX on BuildContext {
  QuotelyColors get qColors =>
      Theme.of(this).extension<QuotelyColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? QuotelyColors.dark
          : QuotelyColors.light);
}
