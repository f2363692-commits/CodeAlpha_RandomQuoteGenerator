import 'package:flutter/material.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Builds a [ResolvedQuoteDisplay] from an immutable Uthmani Quranic verse so
/// it can be shared as text or rendered locally as a high-resolution image via
/// [QuoteImageGeneratorScreen] with Surah name and Ayah number.
ResolvedQuoteDisplay buildAyahShareDisplay({
  required QuranSurah surah,
  required QuranVerse verse,
  required bool isArabic,
}) {
  final citation = isArabic
      ? 'سورة ${surah.nameAr} — الآية ${verse.ayahNumber}'
      : 'Surah ${surah.nameEn} (${surah.nameAr}) — Ayah ${verse.ayahNumber}';

  return ResolvedQuoteDisplay(
    quoteId: verse.id,
    primaryText: '﴿ ${verse.textUthmani} ﴾',
    primaryLanguage: 'ar',
    authorName: citation,
    categoryName: isArabic ? 'القرآن الكريم' : 'Holy Quran',
    attributionStatus: 'verified',
    sourceName: isArabic
        ? 'المصحف الشريف • الرسم العثماني'
        : 'Holy Quran • Uthmani Script',
  );
}

/// Converts Western digits into Arabic-Indic digits when rendering Arabic
/// Ayah ornaments for authentic mushaf readability.
String toArabicIndicDigits(int value) {
  const map = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  final str = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < str.length; i++) {
    final code = str.codeUnitAt(i) - 48;
    if (code >= 0 && code <= 9) {
      buffer.write(map[code]);
    } else {
      buffer.write(str[i]);
    }
  }
  return buffer.toString();
}

/// Editorial numeral badge for Surah numbers (`1..114`).
class SurahNumberMedallion extends StatelessWidget {
  const SurahNumberMedallion({
    super.key,
    required this.number,
    required this.isAvailable,
  });

  final int number;
  final bool isAvailable;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = isAvailable
        ? scheme.primary.withValues(alpha: 0.12)
        : scheme.surfaceContainerHighest.withValues(alpha: 0.6);
    final fg = isAvailable
        ? scheme.primary
        : scheme.onSurface.withValues(alpha: 0.55);

    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isAvailable
              ? scheme.primary.withValues(alpha: 0.28)
              : scheme.outline.withValues(alpha: 0.6),
        ),
      ),
      child: Text(
        '$number',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: fg,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

/// Ornate Ayah number badge rendered beside/after each Uthmani verse.
class AyahNumberOrnament extends StatelessWidget {
  const AyahNumberOrnament({
    super.key,
    required this.ayahNumber,
    required this.isArabic,
  });

  final int ayahNumber;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = isArabic ? toArabicIndicDigits(ayahNumber) : '$ayahNumber';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.secondary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.secondary.withValues(alpha: 0.35)),
      ),
      child: Text(
        '﴿$label﴾',
        // Ornate parentheses are not mirrored by BiDi, so they only enclose the
        // number correctly when the run is laid out right-to-left.
        textDirection: TextDirection.rtl,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: scheme.secondary,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
    );
  }
}

/// Transparent editorial notice banner used for content-completeness notices
/// and Tafsir summary disclaimers.
class IslamicTransparencyBanner extends StatelessWidget {
  const IslamicTransparencyBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.accentColor,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = accentColor ?? scheme.secondary;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders immutable Uthmani Quranic text strictly in RTL with generous line
/// spacing suitable for comfortable long-form reading.
class UthmaniVerseText extends StatelessWidget {
  const UthmaniVerseText({
    super.key,
    required this.textUthmani,
    this.fontSize = 24,
    this.textAlign = TextAlign.right,
    this.maxLines,
    this.overflow,
  });

  final String textUthmani;
  final double fontSize;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Text(
        textUthmani,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          height: 2.05,
          letterSpacing: 0,
          color: scheme.onSurface,
        ),
      ),
    );
  }
}
