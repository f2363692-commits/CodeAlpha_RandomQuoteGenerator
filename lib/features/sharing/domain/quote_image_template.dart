import 'package:flutter/material.dart';

/// Visual template definition for the offline Quote Image Generator.
class QuoteImageTemplate {
  const QuoteImageTemplate({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.backgroundColors,
    required this.textColor,
    required this.authorColor,
    required this.accentColor,
    required this.borderColor,
    required this.isDark,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final List<Color> backgroundColors;
  final Color textColor;
  final Color authorColor;
  final Color accentColor;
  final Color borderColor;
  final bool isDark;

  String label(bool isArabic) => isArabic ? nameAr : nameEn;

  static const List<QuoteImageTemplate> presets = [
    QuoteImageTemplate(
      id: 'parchment',
      nameEn: 'Warm Parchment',
      nameAr: 'ورق دافئ',
      backgroundColors: [Color(0xFFFAF6EE), Color(0xFFF2EAD9)],
      textColor: Color(0xFF1B1917),
      authorColor: Color(0xFF1F3A3D),
      accentColor: Color(0xFFB38642),
      borderColor: Color(0xFFDDD3BF),
      isDark: false,
    ),
    QuoteImageTemplate(
      id: 'obsidian_gold',
      nameEn: 'Obsidian Gold',
      nameAr: 'أسود وذهبي',
      backgroundColors: [Color(0xFF121417), Color(0xFF1C2026)],
      textColor: Color(0xFFF5F1E8),
      authorColor: Color(0xFFD6AD60),
      accentColor: Color(0xFFD6AD60),
      borderColor: Color(0xFF343A43),
      isDark: true,
    ),
    QuoteImageTemplate(
      id: 'emerald',
      nameEn: 'Forest Editorial',
      nameAr: 'زمردي تحريري',
      backgroundColors: [Color(0xFF153134), Color(0xFF1F4549)],
      textColor: Color(0xFFF7F3EA),
      authorColor: Color(0xFFE0C289),
      accentColor: Color(0xFFD4B47A),
      borderColor: Color(0xFF2D595E),
      isDark: true,
    ),
    QuoteImageTemplate(
      id: 'midnight',
      nameEn: 'Midnight Slate',
      nameAr: 'كحلي ليلي',
      backgroundColors: [Color(0xFF141B2D), Color(0xFF23304C)],
      textColor: Color(0xFFF8FAFC),
      authorColor: Color(0xFFE5B96F),
      accentColor: Color(0xFF8FA7D1),
      borderColor: Color(0xFF334469),
      isDark: true,
    ),
    QuoteImageTemplate(
      id: 'sandstone',
      nameEn: 'Sandstone Rose',
      nameAr: 'رملي ناعم',
      backgroundColors: [Color(0xFFF5E9DE), Color(0xFFEAD6C6)],
      textColor: Color(0xFF2B1D17),
      authorColor: Color(0xFF7D452D),
      accentColor: Color(0xFFA66041),
      borderColor: Color(0xFFD8BEAA),
      isDark: false,
    ),
  ];
}

/// Aspect ratio presets for exported quotation images.
enum QuoteImageAspectRatio {
  square(1.0, '1:1'),
  portrait(4 / 5, '4:5');

  const QuoteImageAspectRatio(this.ratio, this.label);

  final double ratio;
  final String label;
}

/// Computes an adaptive font size so long Arabic, English, or mixed quotes
/// remain crisp and never clip outside card boundaries.
double computeAdaptiveQuoteFontSize({
  required String primaryText,
  required bool isArabic,
  required bool hasSecondaryText,
}) {
  final length = primaryText.trim().length + (hasSecondaryText ? 65 : 0);
  if (length <= 75) return isArabic ? 25 : 23;
  if (length <= 135) return isArabic ? 21 : 19.5;
  if (length <= 210) return isArabic ? 18.5 : 17;
  return isArabic ? 16 : 15;
}
