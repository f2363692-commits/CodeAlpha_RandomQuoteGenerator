import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quotely/features/quotes/acquisition/quote_source_adapter.dart';

/// Adapter for DummyJSON Quotes REST API (`https://dummyjson.com/quotes`).
/// Live-verified: HTTP 200, no API key required, 1,454 English quotes.
class DummyJsonQuoteAdapter implements QuoteSourceAdapter {
  DummyJsonQuoteAdapter({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_dummyjson_quotes';

  @override
  String get displayName => 'DummyJSON Quotes API';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 5}) async {
    final count = limit.clamp(1, 20);
    final response = await _client
        .get(
          Uri.parse('https://dummyjson.com/quotes/random/$count'),
          headers: const {'User-Agent': 'QuotelyApp/1.0'},
        )
        .timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      throw HttpException(
        'DummyJSON returned HTTP ${response.statusCode}',
        uri: response.request?.url,
      );
    }

    final decoded = jsonDecode(response.body);
    final items = decoded is List ? decoded : [decoded];
    final records = <AcquiredQuoteRecord>[];
    for (final raw in items) {
      if (raw is! Map<String, dynamic>) continue;
      final text = (raw['quote'] as String? ?? '').trim();
      final author = (raw['author'] as String? ?? '').trim();
      if (text.isEmpty || author.isEmpty) continue;
      records.add(
        AcquiredQuoteRecord(
          originalText: text,
          originalLanguage: 'en',
          authorName: author,
          categorySlug: 'wisdom',
          sourceName: 'DummyJSON Quotes API',
          sourceUrl: 'https://dummyjson.com/quotes',
          licenseCode: 'mit',
          licenseName: 'MIT License',
          attributionStatus: 'attributed',
          licenseEvidence:
              'https://github.com/Ovi/DummyJSON/blob/master/LICENSE',
        ),
      );
    }
    return records;
  }
}

/// Adapter for Stoic Quote API (`https://stoic.tekloon.net/stoic-quote`).
/// Live-verified: HTTP 200, no API key required.
class StoicQuoteAdapter implements QuoteSourceAdapter {
  StoicQuoteAdapter({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_stoic_tekloon';

  @override
  String get displayName => 'Stoic Quotes API';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 3}) async {
    final count = limit.clamp(1, 5);
    final records = <AcquiredQuoteRecord>[];
    for (var i = 0; i < count; i++) {
      final response = await _client
          .get(
            Uri.parse('https://stoic.tekloon.net/stoic-quote'),
            headers: const {'User-Agent': 'QuotelyApp/1.0'},
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) {
        throw HttpException(
          'Stoic API returned HTTP ${response.statusCode}',
          uri: response.request?.url,
        );
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) continue;
      final data = decoded['data'];
      if (data is! Map<String, dynamic>) continue;
      final text = (data['quote'] as String? ?? '').trim();
      final author = (data['author'] as String? ?? '').trim();
      if (text.length < 10 || author.length < 2) continue;
      records.add(
        AcquiredQuoteRecord(
          originalText: text,
          originalLanguage: 'en',
          authorName: author,
          categorySlug: 'philosophy',
          sourceName: 'Stoic Quotes API (tekloon.net)',
          sourceUrl:
              'https://github.com/tlcheah2/stoic-quote-lambda-public-api',
          licenseCode: 'public_api_unlicensed',
          licenseName: 'Public API (Attribution Preserved)',
          attributionStatus: 'attributed',
          licenseEvidence: 'https://stoic.tekloon.net/stoic-quote',
        ),
      );
    }
    return records;
  }
}

/// Adapter for FavQs Quote of the Day (`https://favqs.com/api/qotd`).
/// Live-verified: HTTP 200, no API key required for QOTD.
class FavQsQotdAdapter implements QuoteSourceAdapter {
  FavQsQotdAdapter({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_favqs_qotd';

  @override
  String get displayName => 'FavQs Quote of the Day';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 1}) async {
    final response = await _client
        .get(
          Uri.parse('https://favqs.com/api/qotd'),
          headers: const {'User-Agent': 'QuotelyApp/1.0'},
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw HttpException(
        'FavQs QOTD returned HTTP ${response.statusCode}',
        uri: response.request?.url,
      );
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) return const [];
    final quote = decoded['quote'];
    if (quote is! Map<String, dynamic>) return const [];
    final text = (quote['body'] as String? ?? '').trim();
    final author = (quote['author'] as String? ?? '').trim();
    final url = (quote['url'] as String? ?? 'https://favqs.com/api/qotd')
        .trim();
    if (text.isEmpty || author.isEmpty) return const [];

    return [
      AcquiredQuoteRecord(
        originalText: text,
        originalLanguage: 'en',
        authorName: author,
        categorySlug: 'wisdom',
        sourceName: 'FavQs Quote of the Day',
        sourceUrl: url,
        licenseCode: 'public_api_attribution',
        licenseName: 'FavQs Public QOTD Endpoint',
        attributionStatus: 'attributed',
        licenseEvidence: url,
      ),
    ];
  }
}

/// Adapter for Hindi Quotes API (`https://hindi-quotes.vercel.app/random`).
/// Backed by MIT-licensed `github.com/nkilm/hindi-quotes`.
class HindiQuotesApiAdapter implements QuoteSourceAdapter {
  HindiQuotesApiAdapter({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_hindi_quotes_vercel';

  @override
  String get displayName => 'Hindi Quotes API (MIT)';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['hi'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 3}) async {
    final count = limit.clamp(1, 5);
    final records = <AcquiredQuoteRecord>[];
    for (var i = 0; i < count; i++) {
      final response = await _client
          .get(
            Uri.parse('https://hindi-quotes.vercel.app/random'),
            headers: const {'User-Agent': 'QuotelyApp/1.0'},
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) {
        throw HttpException(
          'HindiQuotes API returned HTTP ${response.statusCode}',
          uri: response.request?.url,
        );
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) continue;
      final text = (decoded['quote'] as String? ?? '').trim();
      if (text.isEmpty) continue;
      final type = (decoded['type'] as String? ?? '').trim().toLowerCase();
      final category = switch (type) {
        'success' => 'success',
        'love' => 'love',
        'motivational' || 'positive' || 'attitude' => 'motivation',
        'sad' => 'life',
        _ => 'wisdom',
      };
      records.add(
        AcquiredQuoteRecord(
          originalText: text,
          originalLanguage: 'hi',
          authorName: 'Hindi Collection (nkilm/hindi-quotes)',
          categorySlug: category,
          sourceName: 'Hindi Quotes API (github.com/nkilm/hindi-quotes)',
          sourceUrl: 'https://github.com/nkilm/hindi-quotes',
          licenseCode: 'mit',
          licenseName: 'MIT License',
          attributionStatus: 'unverified',
          licenseEvidence:
              'https://github.com/nkilm/hindi-quotes/blob/main/LICENSE',
          authorNationality: 'Indian',
        ),
      );
    }
    return records;
  }
}

/// Adapter for Recite Literary Quotes API (`https://recite.onrender.com/api/v1/random`).
/// Live-verified: HTTP 200, no API key required, includes `book` & `author`.
class ReciteBookQuoteAdapter implements QuoteSourceAdapter {
  ReciteBookQuoteAdapter({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_recite_literary';

  @override
  String get displayName => 'Recite Literary Quotes API';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 3}) async {
    final count = limit.clamp(1, 5);
    final records = <AcquiredQuoteRecord>[];
    for (var i = 0; i < count; i++) {
      final response = await _client
          .get(
            Uri.parse('https://recite.onrender.com/api/v1/random'),
            headers: const {'User-Agent': 'QuotelyApp/1.0'},
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) {
        throw HttpException(
          'Recite API returned HTTP ${response.statusCode}',
          uri: response.request?.url,
        );
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) continue;
      final text = (decoded['quote'] as String? ?? '').trim();
      final author = (decoded['author'] as String? ?? '').trim();
      final book = (decoded['book'] as String? ?? '').trim();
      if (text.length < 10 || author.length < 2) continue;
      final sourceName = book.isNotEmpty
          ? 'Recite API — $book'
          : 'Recite Literary Quotes API';
      records.add(
        AcquiredQuoteRecord(
          originalText: text,
          originalLanguage: 'en',
          authorName: author,
          categorySlug: 'literature',
          sourceName: sourceName,
          sourceUrl: 'https://recite.onrender.com/api/v1/random',
          licenseCode: 'public_api_attribution',
          licenseName: 'Recite Public Literary API',
          attributionStatus: 'attributed',
          licenseEvidence: 'https://recite.onrender.com/api/v1/random',
        ),
      );
    }
    return records;
  }
}

/// Adapter for PoetryDB (`https://poetrydb.org/random/1`).
/// Live-verified: HTTP 200, no API key required, classic public-domain poetry.
class PoetryDbQuoteAdapter implements QuoteSourceAdapter {
  PoetryDbQuoteAdapter({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get sourceId => 'api_poetrydb';

  @override
  String get displayName => 'PoetryDB API';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 2}) async {
    final count = limit.clamp(1, 3);
    final response = await _client
        .get(
          Uri.parse('https://poetrydb.org/random/$count'),
          headers: const {'User-Agent': 'QuotelyApp/1.0'},
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw HttpException(
        'PoetryDB returned HTTP ${response.statusCode}',
        uri: response.request?.url,
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) return const [];
    final records = <AcquiredQuoteRecord>[];
    for (final raw in decoded) {
      if (raw is! Map<String, dynamic>) continue;
      final author = (raw['author'] as String? ?? '').trim();
      final title = (raw['title'] as String? ?? '').trim();
      final rawLines = raw['lines'];
      if (author.length < 2 || rawLines is! List) continue;
      final lines = rawLines
          .map((e) => e.toString().trim())
          .where((l) => l.isNotEmpty)
          .take(4)
          .toList();
      if (lines.length < 2) continue;
      final excerpt = lines.join('\n');
      if (excerpt.length < 15) continue;
      records.add(
        AcquiredQuoteRecord(
          originalText: excerpt,
          originalLanguage: 'en',
          authorName: author,
          categorySlug: 'literature',
          sourceName: title.isNotEmpty ? 'PoetryDB — $title' : 'PoetryDB',
          sourceUrl: 'https://poetrydb.org',
          licenseCode: 'public_domain',
          licenseName: 'Public Domain (PoetryDB)',
          attributionStatus: 'verified',
          licenseEvidence: 'https://poetrydb.org',
        ),
      );
    }
    return records;
  }
}

/// Lightweight RFC-4180 CSV parser for external CSV quote datasets.
class CsvQuoteDatasetParser {
  const CsvQuoteDatasetParser._();

  static List<List<String>> parseRows(String csvContent) {
    final rows = <List<String>>[];
    var currentRow = <String>[];
    var currentField = StringBuffer();
    var inQuotes = false;

    for (var i = 0; i < csvContent.length; i++) {
      final ch = csvContent[i];
      if (inQuotes) {
        if (ch == '"') {
          if (i + 1 < csvContent.length && csvContent[i + 1] == '"') {
            currentField.write('"');
            i++;
          } else {
            inQuotes = false;
          }
        } else {
          currentField.write(ch);
        }
      } else {
        if (ch == '"') {
          inQuotes = true;
        } else if (ch == ',') {
          currentRow.add(currentField.toString().trim());
          currentField = StringBuffer();
        } else if (ch == '\r') {
          continue;
        } else if (ch == '\n') {
          currentRow.add(currentField.toString().trim());
          if (currentRow.any((cell) => cell.isNotEmpty)) {
            rows.add(currentRow);
          }
          currentRow = <String>[];
          currentField = StringBuffer();
        } else {
          currentField.write(ch);
        }
      }
    }
    if (currentField.isNotEmpty || currentRow.isNotEmpty) {
      currentRow.add(currentField.toString().trim());
      if (currentRow.any((cell) => cell.isNotEmpty)) {
        rows.add(currentRow);
      }
    }
    return rows;
  }
}

class HttpException implements Exception {
  const HttpException(this.message, {this.uri});
  final String message;
  final Uri? uri;

  @override
  String toString() => uri == null ? message : '$message ($uri)';
}
