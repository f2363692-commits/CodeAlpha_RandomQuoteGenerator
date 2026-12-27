import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_connection.dart';
import 'package:quotely/features/quotes/acquisition/local_quote_import_service.dart';
import 'package:quotely/features/quotes/domain/quote_provenance.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_provenance_sheet.dart';

void main() {
  test(
    'LocalQuoteImportService previews JSON/CSV, rejects invalid rows, detects duplicates, creates backup, and commits to FTS5',
    () async {
      final tmp = await Directory.systemTemp.createTemp('quotely_import_test_');
      addTearDown(() => tmp.delete(recursive: true));

      final fakeDbFile = File(
        '${tmp.path}${Platform.pathSeparator}$kLocalDbFileName',
      );
      await fakeDbFile.writeAsString('backup-seed-bytes');

      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final service = LocalQuoteImportService(db);

      // 1. CSV preview with 1 valid, 1 duplicate, 1 invalid
      const csvInput =
          'text,language,author,source_name,source_url,attribution_status\n'
          '"Knowledge is the life of the mind.",en,Abu Bakr,Classical Sayings,https://example.org/sayings,attributed\n'
          '"Knowledge is the life of the mind.",en,Abu Bakr,Classical Sayings,https://example.org/sayings,attributed\n'
          '"Bad",xx,,Missing Source,,attributed\n';

      final preview = await service.previewContent(
        fileName: 'sample.csv',
        content: csvInput,
      );

      expect(preview.format, 'csv');
      expect(preview.totalRows, 3);
      expect(preview.eligibleCount, 1);
      expect(preview.duplicateCount, 1);
      expect(preview.rejectedCount, 1);
      expect(
        preview.rejectedRows.single.reasons.length,
        greaterThanOrEqualTo(3),
      );

      final commit = await service.commitPreview(
        preview,
        overrideBackupDirectoryPath: tmp.path,
      );
      expect(commit.insertedCount, 1);
      expect(commit.backupPath, isNotNull);
      expect(File(commit.backupPath!).existsSync(), isTrue);

      // Verify FTS5 search finds the imported quote
      final hits = await db.searchQuotesAdvanced(
        rawQuery: 'life of the mind',
        languageCode: 'en',
      );
      expect(hits, hasLength(1));

      // 2. JSON preview detects existing DB duplicate
      const jsonInput =
          '[{"quote":"Knowledge is the life of the mind.","lang":"en","author":"Abu Bakr","source":"Classical Sayings"}]';
      final jsonPreview = await service.previewContent(
        fileName: 'dup.json',
        content: jsonInput,
      );
      expect(jsonPreview.format, 'json');
      expect(jsonPreview.eligibleCount, 0);
      expect(jsonPreview.duplicateCount, 1);
    },
  );

  testWidgets(
    'QuoteProvenanceSheet displays provenance metadata and attribution level',
    (tester) async {
      final details = QuoteWithDetails(
        quote: Quote(
          id: 1,
          originalText:
              'Studies serve for delight, for ornament, and for ability.',
          originalLanguage: 'en',
          translationStatus: 'native',
          authorId: 1,
          categoryId: 1,
          sourceId: 1,
          attributionStatus: 'verified',
          licenseId: 1,
          originalWorkRights: 'Public Domain',
          translationRights: 'N/A',
          licenseEvidence:
              'https://en.wikisource.org/wiki/The_Essays_of_Francis_Bacon/L_Of_Studies',
          origin: 'editorial',
          searchTextAr: '',
          searchTextEn:
              'studies serve for delight for ornament and for ability',
          searchTextHi: '',
          createdAt: DateTime(2026),
        ),
        author: Author(id: 1, nameAr: 'فرانسيس بيكون', nameEn: 'Francis Bacon'),
        category: Category(
          id: 1,
          slug: 'wisdom',
          nameAr: 'الحكمة',
          nameEn: 'Wisdom',
          icon: 'auto_awesome',
          isActive: true,
          sortOrder: 1,
        ),
        license: License(
          id: 1,
          code: 'public_domain',
          name: 'Public Domain',
          allowsRedistribution: true,
          requiresAttribution: true,
        ),
        source: Source(
          id: 1,
          sourceName: 'The Essays of Francis Bacon — L Of Studies',
          sourceUrl:
              'https://en.wikisource.org/wiki/The_Essays_of_Francis_Bacon/L_Of_Studies',
          bibliographicReference:
              'Francis Bacon, The Essays, Of Studies, p. 12.',
          licenseId: 1,
        ),
        isFavorite: false,
      );

      const resolved = ResolvedQuoteDisplay(
        quoteId: 1,
        primaryText:
            'Studies serve for delight, for ornament, and for ability.',
        primaryLanguage: 'en',
        authorName: 'Francis Bacon',
        categoryName: 'Wisdom',
        attributionStatus: 'verified',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showQuoteProvenanceSheet(
                  context,
                  details: details,
                  resolved: resolved,
                ),
                child: const Text('Open Provenance'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Provenance'));
      await tester.pumpAndSettle();

      expect(find.text('Verified Primary'), findsOneWidget);
      expect(find.text('Francis Bacon'), findsOneWidget);
      expect(find.text('The Essays of Francis Bacon'), findsOneWidget);
      expect(find.text('L Of Studies'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('Open Original Source'), findsOneWidget);
    },
  );

  test(
    'QuoteProvenanceInfo classifies all 6 attribution statuses accurately',
    () {
      QuoteWithDetails makeDetails(
        String status, {
        String origin = 'editorial',
      }) {
        return QuoteWithDetails(
          quote: Quote(
            id: 1,
            originalText: 'Sample text',
            originalLanguage: 'en',
            translationStatus: 'native',
            authorId: 1,
            categoryId: 1,
            attributionStatus: status,
            licenseId: 1,
            originalWorkRights: 'PD',
            translationRights: 'N/A',
            licenseEvidence: 'https://example.org',
            origin: origin,
            searchTextAr: '',
            searchTextEn: 'sample text',
            searchTextHi: '',
            createdAt: DateTime(2026),
          ),
          author: Author(id: 1, nameAr: 'Author', nameEn: 'Author'),
          category: Category(
            id: 1,
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
            isActive: true,
            sortOrder: 1,
          ),
          license: License(
            id: 1,
            code: 'pd',
            name: 'PD',
            allowsRedistribution: true,
            requiresAttribution: true,
          ),
          source: Source(
            id: 1,
            sourceName: 'Book — Chapter',
            sourceUrl: 'https://en.wikisource.org/wiki/Test',
            licenseId: 1,
          ),
          isFavorite: false,
        );
      }

      const resolved = ResolvedQuoteDisplay(
        quoteId: 1,
        primaryText: 'Sample text',
        primaryLanguage: 'en',
        authorName: 'Author',
        categoryName: 'Wisdom',
        attributionStatus: 'verified',
      );

      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('verified_primary'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.verifiedPrimary,
      );
      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('verified_secondary'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.verifiedSecondary,
      );
      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('attributed'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.attributed,
      );
      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('disputed'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.disputed,
      );
      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('misattributed'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.misattributed,
      );
      expect(
        QuoteProvenanceInfo.fromDetails(
          makeDetails('unverified'),
          resolved,
          isArabic: false,
        ).level,
        QuoteAttributionLevel.unverified,
      );
    },
  );
}
