import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_connection.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:quotely/features/quotes/acquisition/online_quote_adapters.dart';
import 'package:quotely/features/quotes/acquisition/quote_source_adapter.dart';
import 'package:quotely/features/quotes/acquisition/quote_sync_service.dart';

class LocalImportRejectedRow {
  const LocalImportRejectedRow({
    required this.rowNumber,
    required this.preview,
    required this.reasons,
  });

  final int rowNumber;
  final String preview;
  final List<String> reasons;
}

class LocalImportPreview {
  const LocalImportPreview({
    required this.fileName,
    required this.format,
    required this.totalRows,
    required this.validRecords,
    required this.duplicateCount,
    required this.rejectedRows,
  });

  final String fileName;
  final String format; // 'json' | 'csv'
  final int totalRows;
  final List<AcquiredQuoteRecord> validRecords;
  final int duplicateCount;
  final List<LocalImportRejectedRow> rejectedRows;

  int get eligibleCount => validRecords.length;
  int get rejectedCount => rejectedRows.length;
}

class LocalImportCommitResult {
  const LocalImportCommitResult({
    required this.insertedCount,
    required this.skippedDuplicateCount,
    required this.rejectedCount,
    this.backupPath,
  });

  final int insertedCount;
  final int skippedDuplicateCount;
  final int rejectedCount;
  final String? backupPath;
}

/// Validates, previews, deduplicates, backs up `quotely.db`, and imports
/// local JSON or CSV quotation files into SQLite + FTS5.
class LocalQuoteImportService {
  LocalQuoteImportService(this.db);

  final AppDatabase db;

  static const Set<String> _validLanguages = {'ar', 'en', 'hi'};
  static const Set<String> _validAttributionStatuses = {
    'verified',
    'verified_primary',
    'verified_secondary',
    'attributed',
    'disputed',
    'misattributed',
    'unverified',
  };

  /// Parses and validates [content] without modifying [db].
  Future<LocalImportPreview> previewContent({
    required String fileName,
    required String content,
  }) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return LocalImportPreview(
        fileName: fileName,
        format: _detectFormat(fileName, trimmed),
        totalRows: 0,
        validRecords: const [],
        duplicateCount: 0,
        rejectedRows: const [
          LocalImportRejectedRow(
            rowNumber: 1,
            preview: '(empty)',
            reasons: ['File content is empty.'],
          ),
        ],
      );
    }

    final format = _detectFormat(fileName, trimmed);
    final rawRows = format == 'json'
        ? _parseJsonRows(trimmed)
        : _parseCsvRows(trimmed);

    final existingNorm = await _loadExistingNormalized();
    final batchNorm = <String>{};

    final valid = <AcquiredQuoteRecord>[];
    final rejected = <LocalImportRejectedRow>[];
    var duplicates = 0;

    for (var i = 0; i < rawRows.length; i++) {
      final rowNum = i + 1;
      final row = rawRows[i];
      final text = (row['text'] ?? '').trim();
      final lang = (row['language'] ?? '').trim().toLowerCase();
      final author = (row['author'] ?? '').trim();
      final sourceName = (row['source_name'] ?? '').trim();
      final sourceUrl = (row['source_url'] ?? '').trim();
      final category = (row['category'] ?? 'wisdom').trim().toLowerCase();
      final licenseCode = (row['license_code'] ?? 'user_imported').trim();
      final attrStatus = (row['attribution_status'] ?? 'attributed')
          .trim()
          .toLowerCase();

      final reasons = <String>[];
      if (text.length < 8) {
        reasons.add('Quote text is missing or shorter than 8 characters.');
      }
      if (!_validLanguages.contains(lang)) {
        reasons.add(
          'Unsupported or missing language "$lang" (expected ar, en, or hi).',
        );
      }
      if (author.isEmpty) {
        reasons.add('Author name is required.');
      }
      if (sourceName.isEmpty) {
        reasons.add('Source name is required.');
      }
      if (!_validAttributionStatuses.contains(attrStatus)) {
        reasons.add('Invalid attribution_status "$attrStatus".');
      }

      if (reasons.isNotEmpty) {
        rejected.add(
          LocalImportRejectedRow(
            rowNumber: rowNum,
            preview: text.isEmpty
                ? '(no text)'
                : (text.length > 50 ? '${text.substring(0, 50)}...' : text),
            reasons: reasons,
          ),
        );
        continue;
      }

      final nk = _dedupKey(text);
      if (existingNorm.contains(nk) || batchNorm.contains(nk)) {
        duplicates++;
        continue;
      }
      batchNorm.add(nk);

      final mappedStatus = switch (attrStatus) {
        'verified_primary' || 'verified_secondary' => 'verified',
        _ => attrStatus,
      };

      valid.add(
        AcquiredQuoteRecord(
          originalText: text,
          originalLanguage: lang,
          authorName: author,
          categorySlug: category.isEmpty ? 'wisdom' : category,
          sourceName: sourceName,
          sourceUrl: sourceUrl,
          licenseCode: licenseCode.isEmpty ? 'user_imported' : licenseCode,
          licenseName: licenseCode.isEmpty ? 'Local File Import' : licenseCode,
          attributionStatus: mappedStatus,
          licenseEvidence: sourceUrl.isNotEmpty ? sourceUrl : fileName,
        ),
      );
    }

    return LocalImportPreview(
      fileName: fileName,
      format: format,
      totalRows: rawRows.length,
      validRecords: valid,
      duplicateCount: duplicates,
      rejectedRows: rejected,
    );
  }

  /// Creates a local SQLite backup if a database file exists, then imports
  /// all eligible records from [preview].
  Future<LocalImportCommitResult> commitPreview(
    LocalImportPreview preview, {
    String? overrideBackupDirectoryPath,
  }) async {
    String? backupPath;
    if (preview.validRecords.isNotEmpty) {
      backupPath = await createDatabaseBackup(
        overrideDirectoryPath: overrideBackupDirectoryPath,
      );
    }

    if (preview.validRecords.isEmpty) {
      return LocalImportCommitResult(
        insertedCount: 0,
        skippedDuplicateCount: preview.duplicateCount,
        rejectedCount: preview.rejectedCount,
        backupPath: backupPath,
      );
    }

    final sync = QuoteSyncService(
      db: db,
      adapters: [_StaticPreviewAdapter(preview.validRecords)],
    );
    final res = await sync.syncAll(
      limitPerAdapter: preview.validRecords.length,
    );

    return LocalImportCommitResult(
      insertedCount: res.insertedCount,
      skippedDuplicateCount: preview.duplicateCount + res.skippedDuplicateCount,
      rejectedCount: preview.rejectedCount,
      backupPath: backupPath,
    );
  }

  /// Copies `quotely.db` to a timestamped backup file prior to import.
  Future<String?> createDatabaseBackup({String? overrideDirectoryPath}) async {
    try {
      final dirPath =
          overrideDirectoryPath ??
          (await getApplicationDocumentsDirectory()).path;
      final dbFile = File(p.join(dirPath, kLocalDbFileName));
      if (!await dbFile.exists()) return null;

      final ts = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .replaceAll('.', '-');
      final backupFile = File(
        p.join(dirPath, 'quotely_pre_import_backup_$ts.db'),
      );
      await dbFile.copy(backupFile.path);
      return backupFile.path;
    } catch (_) {
      return null;
    }
  }

  String _detectFormat(String fileName, String content) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.json')) return 'json';
    if (lower.endsWith('.csv')) return 'csv';
    if (content.startsWith('{') || content.startsWith('[')) return 'json';
    return 'csv';
  }

  List<Map<String, String>> _parseJsonRows(String raw) {
    final decoded = jsonDecode(raw);
    final List<dynamic> list;
    if (decoded is List) {
      list = decoded;
    } else if (decoded is Map<String, dynamic>) {
      final quotes = decoded['quotes'];
      list = quotes is List ? quotes : [decoded];
    } else {
      throw const FormatException('JSON root must be an array or an object.');
    }

    return list.map((item) {
      if (item is! Map<String, dynamic>) return <String, String>{};
      return {
        'text': (item['original_text'] ?? item['text'] ?? item['quote'] ?? '')
            .toString(),
        'language':
            (item['original_language'] ??
                    item['language'] ??
                    item['lang'] ??
                    '')
                .toString(),
        'author': (item['author'] ?? item['author_name'] ?? '').toString(),
        'category': (item['category_slug'] ?? item['category'] ?? 'wisdom')
            .toString(),
        'source_name': (item['source_name'] ?? item['source'] ?? '').toString(),
        'source_url': (item['source_url'] ?? item['url'] ?? '').toString(),
        'license_code':
            (item['license_code'] ?? item['license'] ?? 'user_imported')
                .toString(),
        'attribution_status': (item['attribution_status'] ?? 'attributed')
            .toString(),
      };
    }).toList();
  }

  List<Map<String, String>> _parseCsvRows(String raw) {
    final rows = CsvQuoteDatasetParser.parseRows(raw);
    if (rows.length < 2) return const [];

    final headers = rows.first.map((h) => h.trim().toLowerCase()).toList();
    int colIndex(List<String> aliases) {
      for (final alias in aliases) {
        final idx = headers.indexOf(alias);
        if (idx >= 0) return idx;
      }
      return -1;
    }

    final textIdx = colIndex(['original_text', 'text', 'quote']);
    final langIdx = colIndex(['original_language', 'language', 'lang']);
    final authorIdx = colIndex(['author', 'author_name']);
    final catIdx = colIndex(['category_slug', 'category', 'tag']);
    final srcNameIdx = colIndex(['source_name', 'source']);
    final srcUrlIdx = colIndex(['source_url', 'url']);
    final licIdx = colIndex(['license_code', 'license']);
    final attrIdx = colIndex(['attribution_status', 'status']);

    String cell(List<String> row, int idx, [String fallback = '']) {
      if (idx < 0 || idx >= row.length) return fallback;
      return row[idx];
    }

    return rows.skip(1).map((row) {
      return {
        'text': cell(row, textIdx),
        'language': cell(row, langIdx),
        'author': cell(row, authorIdx),
        'category': cell(row, catIdx, 'wisdom'),
        'source_name': cell(row, srcNameIdx),
        'source_url': cell(row, srcUrlIdx),
        'license_code': cell(row, licIdx, 'user_imported'),
        'attribution_status': cell(row, attrIdx, 'attributed'),
      };
    }).toList();
  }

  Future<Set<String>> _loadExistingNormalized() async {
    final rows = await db
        .customSelect('SELECT original_text FROM quotes')
        .get();
    return rows
        .map((r) => _dedupKey(r.read<String>('original_text')))
        .where((k) => k.isNotEmpty)
        .toSet();
  }

  static String _dedupKey(String text) {
    final normalized = SearchNormalizer.normalizeArabic(text);
    return normalized
        .replaceAll(RegExp(r'[^\w\u0600-\u06FF\u0900-\u097F]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}

class _StaticPreviewAdapter implements QuoteSourceAdapter {
  _StaticPreviewAdapter(this._records);
  final List<AcquiredQuoteRecord> _records;

  @override
  String get sourceId => 'local_file_import';

  @override
  String get displayName => 'Local File Import';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.localDataset;

  @override
  List<String> get supportedLanguages => const ['ar', 'en', 'hi'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 100}) async =>
      _records;
}
