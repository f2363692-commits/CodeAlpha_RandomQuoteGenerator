import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Six standardized provenance classifications + personal user entries.
enum QuoteAttributionLevel {
  verifiedPrimary,
  verifiedSecondary,
  attributed,
  disputed,
  misattributed,
  unverified,
  personal,
}

/// Unified provenance structure extracted from a [QuoteWithDetails] record
/// for transparent display in the Quote Provenance Details sheet.
class QuoteProvenanceInfo {
  const QuoteProvenanceInfo({
    required this.level,
    required this.authorName,
    required this.originalLanguage,
    required this.sourceType,
    required this.attributionEvidence,
    this.originalWork,
    this.book,
    this.chapter,
    this.page,
    this.sourceUrl,
    this.licenseName,
    this.licenseUrl,
    this.translatorAttribution,
    this.bibliographicReference,
  });

  final QuoteAttributionLevel level;
  final String authorName;
  final String originalLanguage;
  final String sourceType;
  final String attributionEvidence;
  final String? originalWork;
  final String? book;
  final String? chapter;
  final String? page;
  final String? sourceUrl;
  final String? licenseName;
  final String? licenseUrl;
  final String? translatorAttribution;
  final String? bibliographicReference;

  bool get hasValidSourceUrl =>
      sourceUrl != null &&
      (sourceUrl!.startsWith('https://') || sourceUrl!.startsWith('http://'));

  static QuoteProvenanceInfo fromDetails(
    QuoteWithDetails details,
    ResolvedQuoteDisplay resolved, {
    required bool isArabic,
  }) {
    final q = details.quote;
    final src = details.source;
    final lic = details.license;

    final level = _classifyLevel(
      origin: q.origin,
      status: q.attributionStatus,
      sourceUrl: src?.sourceUrl,
      sourceName: src?.sourceName,
    );

    final rawSourceName = isArabic
        ? (src?.sourceNameAr ?? src?.sourceName ?? '')
        : (src?.sourceName ?? '');

    String? work;
    String? book;
    String? chapter;
    if (rawSourceName.isNotEmpty) {
      final parts = rawSourceName.split('—');
      work = parts.first.trim();
      book = work;
      if (parts.length > 1) {
        chapter = parts.sublist(1).join('—').trim();
      }
    }

    final bib = src?.bibliographicReference?.trim();
    String? page;
    if (bib != null && bib.isNotEmpty) {
      final pageMatch = RegExp(
        r'(?:p\.|pp\.|page|ص|صفحة)\s*([0-9\-]+)',
        caseSensitive: false,
      ).firstMatch(bib);
      if (pageMatch != null) {
        page = pageMatch.group(1);
      }
    }

    final sourceType = _inferSourceType(
      origin: q.origin,
      sourceUrl: src?.sourceUrl,
      isArabic: isArabic,
    );

    return QuoteProvenanceInfo(
      level: level,
      authorName: resolved.authorName,
      originalLanguage: q.originalLanguage,
      sourceType: sourceType,
      attributionEvidence: q.licenseEvidence.trim().isNotEmpty
          ? q.licenseEvidence.trim()
          : (src?.bibliographicReference ?? ''),
      originalWork: work,
      book: book,
      chapter: chapter,
      page: page,
      sourceUrl: src?.sourceUrl?.trim(),
      licenseName: lic.name,
      licenseUrl: lic.url,
      translatorAttribution: q.translatorAttribution?.trim(),
      bibliographicReference: bib,
    );
  }

  static QuoteAttributionLevel _classifyLevel({
    required String origin,
    required String status,
    String? sourceUrl,
    String? sourceName,
  }) {
    if (origin == 'user') {
      return status == 'unverified'
          ? QuoteAttributionLevel.unverified
          : QuoteAttributionLevel.personal;
    }
    switch (status.toLowerCase()) {
      case 'verified_primary':
        return QuoteAttributionLevel.verifiedPrimary;
      case 'verified_secondary':
        return QuoteAttributionLevel.verifiedSecondary;
      case 'verified':
        final url = (sourceUrl ?? '').toLowerCase();
        final name = (sourceName ?? '').toLowerCase();
        if (url.contains('wikisource') ||
            url.contains('poetrydb') ||
            name.contains('wikisource')) {
          return QuoteAttributionLevel.verifiedPrimary;
        }
        return QuoteAttributionLevel.verifiedSecondary;
      case 'disputed':
        return QuoteAttributionLevel.disputed;
      case 'misattributed':
        return QuoteAttributionLevel.misattributed;
      case 'unverified':
        return QuoteAttributionLevel.unverified;
      case 'attributed':
      case 'traditional':
      default:
        return QuoteAttributionLevel.attributed;
    }
  }

  static String _inferSourceType({
    required String origin,
    String? sourceUrl,
    required bool isArabic,
  }) {
    if (origin == 'user') {
      return isArabic ? 'إدخال شخصي من المستخدم' : 'User Entry';
    }
    final url = (sourceUrl ?? '').toLowerCase();
    if (url.contains('wikisource')) {
      return isArabic
          ? 'عمل أدبي / كتاب أصلي (ويكي مصدر)'
          : 'Primary Literary Work (Wikisource)';
    }
    if (url.contains('wikiquote')) {
      return isArabic
          ? 'موسوعة اقتباسات (ويكي الاقتباس)'
          : 'Citation Archive (Wikiquote)';
    }
    if (url.contains('github.com')) {
      return isArabic
          ? 'مستودع بيانات مفتوح (GitHub)'
          : 'Open Dataset Repository (GitHub)';
    }
    if (url.contains('api') ||
        url.contains('dummyjson') ||
        url.contains('favqs') ||
        url.contains('poetrydb')) {
      return isArabic ? 'واجهة برمجية عامة (API)' : 'Public Quote API';
    }
    return isArabic ? 'مصدر تحريري موثق' : 'Editorial Source';
  }
}
