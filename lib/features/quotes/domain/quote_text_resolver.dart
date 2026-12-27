import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';

/// Resolved, ready-to-render bilingual representation of a quotation.
class ResolvedQuoteDisplay {
  const ResolvedQuoteDisplay({
    required this.quoteId,
    required this.primaryText,
    required this.primaryLanguage,
    required this.authorName,
    required this.categoryName,
    required this.attributionStatus,
    this.secondaryText,
    this.secondaryLanguage,
    this.sourceName,
    this.translatorAttribution,
  });

  final int quoteId;
  final String primaryText;
  final String primaryLanguage;
  final String? secondaryText;
  final String? secondaryLanguage;
  final String authorName;
  final String categoryName;
  final String attributionStatus;
  final String? sourceName;
  final String? translatorAttribution;

  bool get hasSecondaryOriginal =>
      secondaryText != null && secondaryText!.trim().isNotEmpty;

  // Unicode Bidirectional Isolate controls for safe plain-text mixed sharing.
  static const String rli = '\u2067'; // Right-to-Left Isolate
  static const String lri = '\u2066'; // Left-to-Right Isolate
  static const String pdi = '\u2069'; // Pop Directional Isolate

  static String _isolate(String text, String lang) {
    final start = lang == 'ar' ? rli : lri;
    return '$start$text$pdi';
  }

  static String _wrapQuoted(String text, String lang) {
    final quoted = lang == 'ar' ? '«$text»' : '“$text”';
    return _isolate(quoted, lang);
  }

  /// Formats the quotation for Copy & Native Share according to the active
  /// display mode and language, using Unicode BiDi isolates to preserve
  /// punctuation and reading direction in mixed-language plain-text apps.
  String formatForSharing() {
    final buffer = StringBuffer();
    buffer.writeln(_wrapQuoted(primaryText, primaryLanguage));
    if (hasSecondaryOriginal) {
      buffer.writeln();
      buffer.writeln(
        _wrapQuoted(secondaryText!, secondaryLanguage ?? primaryLanguage),
      );
    }
    buffer.writeln();
    final attributionLine = StringBuffer('— $authorName');
    if (sourceName != null && sourceName!.trim().isNotEmpty) {
      attributionLine.write(' (${sourceName!.trim()})');
    }
    buffer.write(_isolate(attributionLine.toString(), primaryLanguage));
    return buffer.toString();
  }
}

/// Resolves quote text strictly according to Quotely SRS Sections 2.3–2.5 & 4.
///
/// Guarantees:
/// - Never silently falls back to another language when selected language text
///   is missing (returns `null` so ineligible quotes are excluded).
/// - Never duplicates identical text in `originalAndTranslation` mode when the
///   quote's original language already matches the selected language.
class QuoteTextResolver {
  QuoteTextResolver._();

  /// Returns `true` if [details] has valid non-empty text in [languageCode].
  static bool isEligibleForLanguage(
    QuoteWithDetails details,
    String languageCode,
  ) {
    return _textForLanguage(details, languageCode) != null;
  }

  /// Resolves [details] for [languageCode] and [displayMode].
  ///
  /// Returns `null` if the quote has no valid text in [languageCode].
  static ResolvedQuoteDisplay? resolve({
    required QuoteWithDetails details,
    required String languageCode,
    required QuoteDisplayMode displayMode,
  }) {
    final selectedText = _textForLanguage(details, languageCode);
    if (selectedText == null) {
      // SRS 2.5: Never silently display a quotation in another language.
      return null;
    }

    final q = details.quote;
    final originalDiffers = q.originalLanguage != languageCode;
    final originalTextClean = q.originalText.trim();

    String primaryText = selectedText;
    String primaryLanguage = languageCode;
    String? secondaryText;
    String? secondaryLanguage;

    switch (displayMode) {
      case QuoteDisplayMode.selectedLanguageOnly:
        primaryText = selectedText;
        primaryLanguage = languageCode;
      case QuoteDisplayMode.translationOnly:
        // Displays the reviewed translation in the selected language when the
        // original language differs; if already native in the selected
        // language, displays the native text cleanly.
        primaryText = selectedText;
        primaryLanguage = languageCode;
      case QuoteDisplayMode.originalAndTranslation:
        primaryText = selectedText;
        primaryLanguage = languageCode;
        // Only attach the original text when originalLanguage differs AND the
        // text is not identical, preventing duplicate text rendering.
        if (originalDiffers &&
            originalTextClean.isNotEmpty &&
            originalTextClean != selectedText) {
          secondaryText = originalTextClean;
          secondaryLanguage = q.originalLanguage;
        }
    }

    final isArabic = languageCode == 'ar';
    final authorName = isArabic ? details.author.nameAr : details.author.nameEn;
    final categoryName = isArabic
        ? details.category.nameAr
        : details.category.nameEn;
    final localizedSourceName = isArabic
        ? ((details.source?.sourceNameAr?.trim().isNotEmpty ?? false)
              ? details.source!.sourceNameAr!.trim()
              : details.source?.sourceName)
        : details.source?.sourceName;

    return ResolvedQuoteDisplay(
      quoteId: q.id,
      primaryText: primaryText,
      primaryLanguage: primaryLanguage,
      secondaryText: secondaryText,
      secondaryLanguage: secondaryLanguage,
      authorName: authorName,
      categoryName: categoryName,
      attributionStatus: q.attributionStatus,
      sourceName: localizedSourceName,
      translatorAttribution: q.translatorAttribution,
    );
  }

  static String? _textForLanguage(
    QuoteWithDetails details,
    String languageCode,
  ) {
    final q = details.quote;
    if (languageCode == 'ar') {
      if (q.originalLanguage == 'ar' && q.originalText.trim().isNotEmpty) {
        return q.originalText.trim();
      }
      final ar = q.arabicTranslation?.trim();
      if (ar != null && ar.isNotEmpty) return ar;
      return null;
    } else if (languageCode == 'hi') {
      if (q.originalLanguage == 'hi' && q.originalText.trim().isNotEmpty) {
        return q.originalText.trim();
      }
      final hi = q.hindiText?.trim();
      if (hi != null && hi.isNotEmpty) return hi;
      return null;
    } else {
      if (q.originalLanguage == 'en' && q.originalText.trim().isNotEmpty) {
        return q.originalText.trim();
      }
      final en = q.englishTranslation?.trim();
      if (en != null && en.isNotEmpty) return en;
      return null;
    }
  }
}
