import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';

void main() {
  late AppDatabase db;
  late int licenseId;
  late int sourceId;
  late int wisdomCatId;
  late int scienceCatId;
  late int mutanabbiId;
  late int einsteinId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());

    licenseId = await db
        .into(db.licenses)
        .insert(
          LicensesCompanion.insert(
            code: 'public_domain',
            name: 'Public Domain',
          ),
        );

    sourceId = await db
        .into(db.sources)
        .insert(
          SourcesCompanion.insert(
            sourceName: 'Wikiquote',
            sourceUrl: const Value('https://en.wikiquote.org'),
            licenseId: licenseId,
          ),
        );

    wisdomCatId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
            sortOrder: const Value(4),
          ),
        );

    scienceCatId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'science',
            nameAr: 'العلم',
            nameEn: 'Science',
            icon: 'science',
            sortOrder: const Value(8),
          ),
        );

    mutanabbiId = await db
        .into(db.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: 'أبو الطيب المتنبي',
            nameEn: 'Al-Mutanabbi',
          ),
        );

    einsteinId = await db
        .into(db.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: 'ألبرت أينشتاين',
            nameEn: 'Albert Einstein',
          ),
        );
  });

  tearDown(() async {
    await db.close();
  });

  group('FTS5 Practical Synchronization & Bilingual Search', () {
    test(
      'inserts quote, preserves original diacritics, and indexes in FTS5',
      () async {
        const originalAr = 'عَلَى قَدْرِ أَهْلِ الْعَزْمِ تَأْتِي الْعَزَائِمُ';
        final id = await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: originalAr,
            originalLanguage: 'ar',
            englishTranslation: const Value(
              'Resolutions come in proportion to the stature of the resolute.',
            ),
            translationStatus: const Value('reviewed'),
            authorId: mutanabbiId,
            categoryId: wisdomCatId,
            sourceId: Value(sourceId),
            attributionStatus: const Value('verified'),
            licenseId: licenseId,
            origin: const Value('editorial'),
          ),
        );

        final stored = await db.getQuoteDetailsById(id);
        expect(stored, isNotNull);
        // Original text must NEVER be modified by normalization.
        expect(stored!.quote.originalText, originalAr);
        expect(await db.countFtsRows(), 1);

        // Search with unvoweled Arabic + unified Alef + Alef Maksura
        final byArText = await db.searchQuotesFts('علي قدر اهل العزم');
        expect(byArText.map((q) => q.quote.id), contains(id));

        // Search with English translation
        final byEnText = await db.searchQuotesFts('resolutions resolute');
        expect(byEnText.map((q) => q.quote.id), contains(id));

        // Search by author name (Arabic with normalized Alef)
        final byAuthor = await db.searchQuotesFts('ابو الطيب المتنبي');
        expect(byAuthor.map((q) => q.quote.id), contains(id));

        // Search by category name
        final byCategory = await db.searchQuotesFts('الحكمة');
        expect(byCategory.map((q) => q.quote.id), contains(id));
      },
    );

    test('preserves Ta Marbuta distinction in FTS5 search', () async {
      final id = await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: 'الْحِكْمَةُ ضَالَّةُ الْمُؤْمِنِ',
          originalLanguage: 'ar',
          authorId: mutanabbiId,
          categoryId: wisdomCatId,
          licenseId: licenseId,
        ),
      );

      final exactTaMarbuta = await db.searchQuotesFts('الحكمة');
      expect(exactTaMarbuta.map((q) => q.quote.id), contains(id));

      // Must NOT blindly match Ha (ه) in place of Ta Marbuta (ة)
      final wrongHa = await db.searchQuotesFts('الحكمه');
      expect(wrongHa, isEmpty);
    });

    test('supports mixed Arabic and English FTS5 queries', () async {
      final id = await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: 'Imagination is more important than knowledge.',
          originalLanguage: 'en',
          arabicTranslation: const Value(
            'الْخَيَالُ أَهَمُّ مِنَ الْمَعْرِفَةِ.',
          ),
          authorId: einsteinId,
          categoryId: scienceCatId,
          sourceId: Value(sourceId),
          licenseId: licenseId,
        ),
      );

      final mixed = await db.searchQuotesFts('الخيال knowledge');
      expect(mixed.map((q) => q.quote.id), contains(id));
    });

    test(
      'synchronizes FTS5 on update without leaving stale terms or duplicates',
      () async {
        final id = await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: 'الإِرَادَةُ تَصْنَعُ الْمُسْتَحِيلَ',
            originalLanguage: 'ar',
            englishTranslation: const Value('Willpower shapes the impossible.'),
            authorId: mutanabbiId,
            categoryId: wisdomCatId,
            licenseId: licenseId,
          ),
        );

        expect(await db.searchQuotesFts('الارادة'), hasLength(1));
        expect(await db.countFtsRows(), 1);

        final updated = await db.updateQuoteWithSearch(
          id,
          const QuotesCompanion(
            originalText: Value('الصَّبْرُ مِفْتَاحُ الْفَرَجِ'),
            englishTranslation: Value('Patience is the key to relief.'),
          ),
        );

        expect(updated, isTrue);
        expect(await db.countFtsRows(), 1);

        // Old text must no longer match in FTS5
        expect(await db.searchQuotesFts('الارادة'), isEmpty);
        expect(await db.searchQuotesFts('willpower'), isEmpty);

        // New text must match immediately
        final newAr = await db.searchQuotesFts('الصبر مفتاح');
        expect(newAr.map((q) => q.quote.id), [id]);
        final newEn = await db.searchQuotesFts('patience relief');
        expect(newEn.map((q) => q.quote.id), [id]);

        // Original text stored with diacritics intact
        final stored = await db.getQuoteDetailsById(id);
        expect(stored!.quote.originalText, 'الصَّبْرُ مِفْتَاحُ الْفَرَجِ');
      },
    );

    test(
      'synchronizes FTS5 on delete via deleteQuoteWithSearch and SQLite trigger',
      () async {
        final id1 = await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: 'النجاح رحلة وليس محطة',
            originalLanguage: 'ar',
            authorId: mutanabbiId,
            categoryId: wisdomCatId,
            licenseId: licenseId,
          ),
        );
        final id2 = await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: 'Curiosity drives discovery.',
            originalLanguage: 'en',
            authorId: einsteinId,
            categoryId: scienceCatId,
            licenseId: licenseId,
          ),
        );

        expect(await db.countFtsRows(), 2);

        // 1) Delete via helper method
        final deleted1 = await db.deleteQuoteWithSearch(id1);
        expect(deleted1, 1);
        expect(await db.countFtsRows(), 1);
        expect(await db.searchQuotesFts('النجاح'), isEmpty);

        // 2) Delete directly via Drift table delete — verified by AFTER DELETE trigger
        await (db.delete(db.quotes)..where((t) => t.id.equals(id2))).go();
        expect(await db.countFtsRows(), 0);
        expect(await db.searchQuotesFts('curiosity'), isEmpty);
      },
    );

    test(
      'triggers synchronize direct Drift insert/update/delete without duplicate indexing',
      () async {
        // Direct table insert bypassing insertQuoteWithSearch
        final rawId = await db
            .into(db.quotes)
            .insert(
              QuotesCompanion.insert(
                originalText: 'Persistence conquers resistance.',
                originalLanguage: 'en',
                arabicTranslation: const Value('المثابرة تتغلب على الصعاب'),
                authorId: einsteinId,
                categoryId: scienceCatId,
                licenseId: licenseId,
              ),
            );

        expect(await db.countFtsRows(), 1);
        expect(
          (await db.searchQuotesFts('persistence')).map((q) => q.quote.id),
          [rawId],
        );

        // Direct table update bypassing updateQuoteWithSearch
        await (db.update(db.quotes)..where((t) => t.id.equals(rawId))).write(
          const QuotesCompanion(
            originalText: Value('Clarity unlocks mastery.'),
          ),
        );

        expect(await db.countFtsRows(), 1);
        expect(await db.searchQuotesFts('persistence'), isEmpty);
        expect((await db.searchQuotesFts('clarity')).map((q) => q.quote.id), [
          rawId,
        ]);

        // Direct table delete
        await (db.delete(db.quotes)..where((t) => t.id.equals(rawId))).go();
        expect(await db.countFtsRows(), 0);
        expect(await db.searchQuotesFts('clarity'), isEmpty);
      },
    );
  });

  group('Database Integrity, Unified Origin & Language Eligibility', () {
    test(
      'enforces foreign keys and cascades favorites/history on quote delete',
      () async {
        // Invalid authorId should throw due to PRAGMA foreign_keys = ON
        await expectLater(
          () => db.insertQuoteWithSearch(
            QuotesCompanion.insert(
              originalText: 'Invalid FK quote',
              originalLanguage: 'en',
              authorId: 99999,
              categoryId: wisdomCatId,
              licenseId: licenseId,
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        final quoteId = await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: 'User personal reflection.',
            originalLanguage: 'en',
            authorId: einsteinId,
            categoryId: scienceCatId,
            licenseId: licenseId,
            origin: const Value('user'),
            attributionStatus: const Value('personal'),
          ),
        );

        expect(await db.toggleFavorite(quoteId), isTrue);
        await db.recordQuoteHistory(quoteId);
        // Consecutive duplicate display should not create duplicate history rows
        await db.recordQuoteHistory(quoteId);
        expect(await db.select(db.quoteHistory).get(), hasLength(1));

        await db.deleteQuoteWithSearch(quoteId);
        expect(await db.select(db.favorites).get(), isEmpty);
        expect(await db.select(db.quoteHistory).get(), isEmpty);
      },
    );

    test('excludes quotes missing translation for selected language', () async {
      final enOnlyId = await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: 'Only in English.',
          originalLanguage: 'en',
          translationStatus: const Value('untranslated'),
          authorId: einsteinId,
          categoryId: scienceCatId,
          licenseId: licenseId,
        ),
      );

      final bilingualId = await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: 'Both languages present.',
          originalLanguage: 'en',
          arabicTranslation: const Value('متوفر باللغتين.'),
          translationStatus: const Value('reviewed'),
          authorId: einsteinId,
          categoryId: scienceCatId,
          licenseId: licenseId,
        ),
      );

      final arEligible = await db.getEligibleQuotesForLanguage('ar');
      expect(arEligible.map((q) => q.quote.id), [bilingualId]);

      final enEligible = await db.getEligibleQuotesForLanguage('en');
      expect(
        enEligible.map((q) => q.quote.id),
        containsAll([enOnlyId, bilingualId]),
      );
    });
  });
}
