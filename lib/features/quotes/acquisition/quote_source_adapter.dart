/// Contract for acquiring quotations from external APIs, datasets, or packages.
enum QuoteAcquisitionKind { onlineApi, localDataset, dartPackage }

/// Normalized quotation record returned by a [QuoteSourceAdapter] prior to
/// validation, deduplication, and SQLite persistence.
class AcquiredQuoteRecord {
  const AcquiredQuoteRecord({
    required this.originalText,
    required this.originalLanguage,
    required this.authorName,
    required this.categorySlug,
    required this.sourceName,
    required this.sourceUrl,
    required this.licenseCode,
    required this.licenseName,
    required this.attributionStatus,
    required this.licenseEvidence,
    this.authorNationality,
  });

  final String originalText;
  final String originalLanguage;
  final String authorName;
  final String categorySlug;
  final String sourceName;
  final String sourceUrl;
  final String licenseCode;
  final String licenseName;
  final String attributionStatus;
  final String licenseEvidence;
  final String? authorNationality;
}

/// Pluggable adapter interface so new online APIs, local JSON/CSV datasets, or
/// Dart packages can be integrated without modifying core UI or repository code.
abstract class QuoteSourceAdapter {
  String get sourceId;
  String get displayName;
  QuoteAcquisitionKind get kind;
  List<String> get supportedLanguages;

  /// Fetches up to [limit] quotation records from this source.
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 5});
}
