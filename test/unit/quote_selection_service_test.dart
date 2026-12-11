import 'dart:math';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/data/daily_quote_storage.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_selection_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late DriftQuotesRepository repository;
  late SharedPreferences prefs;
  late SharedPreferencesDailyQuoteStorage dailyStorage;
  late int licenseId;
  late int catId;
  late int authorId;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dailyStorage = SharedPreferencesDailyQuoteStorage(prefs);

    db = AppDatabase(NativeDatabase.memory());
    repository = DriftQuotesRepository(db);

    licenseId = await db
        .into(db.licenses)
        .insert(
          LicensesCompanion.insert(
            code: 'public_domain',
            name: 'Public Domain',
          ),
        );
    catId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
          ),
        );
    authorId = await db
        .into(db.authors)
        .insert(AuthorsCompanion.insert(nameAr: 'سقراط', nameEn: 'Socrates'));
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> addQuote({
    required String originalText,
    required String originalLanguage,
    String? ar,
    String? en,
  }) {
    return db.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: originalText,
        originalLanguage: originalLanguage,
        arabicTranslation: Value(ar),
        englishTranslation: Value(en),
        authorId: authorId,
        categoryId: catId,
        licenseId: licenseId,
      ),
    );
  }

  group('QuoteSelectionService — Real SQLite & SharedPreferences Tests', () {
    test('handles single-item collection gracefully without error', () async {
      final onlyId = await addQuote(
        originalText: 'Single quote.',
        originalLanguage: 'en',
        ar: 'اقتباس وحيد.',
      );

      final service = QuoteSelectionService(
        repository: repository,
        dailyQuoteStorage: dailyStorage,
        random: Random(42),
      );

      final first = await service.pickRandomQuote(languageCode: 'en');
      final second = await service.pickRandomQuote(
        languageCode: 'en',
        excludeQuoteId: first!.quote.id,
      );

      expect(first.quote.id, onlyId);
      expect(second!.quote.id, onlyId);
    });

    test('prevents immediate repetition whenever alternatives exist', () async {
      await addQuote(originalText: 'Quote A', originalLanguage: 'en', ar: 'أ');
      await addQuote(originalText: 'Quote B', originalLanguage: 'en', ar: 'ب');

      final service = QuoteSelectionService(
        repository: repository,
        dailyQuoteStorage: dailyStorage,
        random: Random(7),
      );

      var previous = await service.pickRandomQuote(languageCode: 'en');
      expect(previous, isNotNull);

      for (var i = 0; i < 15; i++) {
        final next = await service.pickRandomQuote(
          languageCode: 'en',
          excludeQuoteId: previous!.quote.id,
        );
        expect(next, isNotNull);
        expect(next!.quote.id, isNot(equals(previous.quote.id)));
        previous = next;
      }
    });

    test(
      'Daily Quote stays stable across restart, new quotes added, and language switch',
      () async {
        await addQuote(
          originalText: 'First bilingual quote',
          originalLanguage: 'en',
          ar: 'أول اقتباس ثنائي اللغة',
        );
        await addQuote(
          originalText: 'Second bilingual quote',
          originalLanguage: 'en',
          ar: 'ثاني اقتباس ثنائي اللغة',
        );

        final dayOne = DateTime(2026, 12, 11, 9, 0);

        // First session
        final serviceSession1 = QuoteSelectionService(
          repository: repository,
          dailyQuoteStorage: dailyStorage,
        );
        final daily1 = await serviceSession1.getDailyQuote(
          languageCode: 'en',
          now: dayOne,
        );
        expect(daily1, isNotNull);

        // Add a new quote to DB mid-day
        await addQuote(
          originalText: 'Third quote added later today',
          originalLanguage: 'en',
          ar: 'اقتباس ثالث أضيف لاحقاً اليوم',
        );

        // Simulate app restart (new service instance reading same SharedPreferences)
        final serviceSession2 = QuoteSelectionService(
          repository: repository,
          dailyQuoteStorage: SharedPreferencesDailyQuoteStorage(prefs),
        );
        final dailyAfterRestartEn = await serviceSession2.getDailyQuote(
          languageCode: 'en',
          now: DateTime(2026, 12, 11, 22, 30),
        );
        final dailyAfterRestartAr = await serviceSession2.getDailyQuote(
          languageCode: 'ar',
          now: DateTime(2026, 12, 11, 22, 35),
        );

        expect(dailyAfterRestartEn!.quote.id, daily1!.quote.id);
        expect(dailyAfterRestartAr!.quote.id, daily1.quote.id);
      },
    );

    test('Daily Quote updates when local calendar date changes', () async {
      for (var i = 1; i <= 10; i++) {
        await addQuote(
          originalText: 'Quote number $i',
          originalLanguage: 'en',
          ar: 'اقتباس رقم $i',
        );
      }

      final service = QuoteSelectionService(
        repository: repository,
        dailyQuoteStorage: dailyStorage,
      );

      final day1 = await service.getDailyQuote(
        languageCode: 'en',
        now: DateTime(2026, 12, 11),
      );
      final day2 = await service.getDailyQuote(
        languageCode: 'en',
        now: DateTime(2026, 12, 12),
      );

      expect(day1, isNotNull);
      expect(day2, isNotNull);
      // Persisted localDate must now be 2026-12-12
      expect(dailyStorage.read()!.localDate, '2026-12-12');
      expect(dailyStorage.read()!.quoteId, day2!.quote.id);
    });
  });
}
