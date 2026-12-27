import 'dart:io';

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
  late int licId;
  late int wisdomCatId;
  late int scienceCatId;
  late int mutanabbiId;
  late int newtonId;
  late int editorialQuote1;
  late int editorialQuote2;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());

    licId = await db
        .into(db.licenses)
        .insert(
          LicensesCompanion.insert(
            code: 'public_domain',
            name: 'Public Domain',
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
    newtonId = await db
        .into(db.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: 'إسحاق نيوتن',
            nameEn: 'Isaac Newton',
          ),
        );

    editorialQuote1 = await db.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: 'عَلَى قَدْرِ أَهْلِ الْعَزْمِ تَأْتِي الْعَزَائِمُ.',
        originalLanguage: 'ar',
        englishTranslation: const Value(
          'Resolutions come in proportion to the stature of the resolute.',
        ),
        authorId: mutanabbiId,
        categoryId: wisdomCatId,
        attributionStatus: const Value('verified'),
        licenseId: licId,
        origin: const Value('editorial'),
      ),
    );

    editorialQuote2 = await db.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText:
            'If I have seen further it is by standing on the shoulders of Giants.',
        originalLanguage: 'en',
        arabicTranslation: const Value(
          'إن كنت قد رأيت أبعد من غيري فذلك لأنني وقفت على أكتاف العمالقة.',
        ),
        authorId: newtonId,
        categoryId: scienceCatId,
        attributionStatus: const Value('verified'),
        licenseId: licId,
        origin: const Value('editorial'),
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('Phase 3 Advanced FTS5 Search & Category Filters', () {
    test(
      'searches Arabic, English, mixed, author, category, and origin filters',
      () async {
        final userId = await db.createUserQuote(
          originalText: 'التركيز الهادئ يصنع الفارق.',
          originalLanguage: 'ar',
          englishTranslation: 'Calm focus makes the difference.',
          categoryId: wisdomCatId,
        );

        // Arabic FTS search
        final arRes = await db.searchQuotesAdvanced(
          rawQuery: 'علي قدر اهل العزم',
          languageCode: 'ar',
        );
        expect(arRes.map((q) => q.quote.id), [editorialQuote1]);

        // English FTS search
        final enRes = await db.searchQuotesAdvanced(
          rawQuery: 'shoulders giants',
          languageCode: 'en',
        );
        expect(enRes.map((q) => q.quote.id), [editorialQuote2]);

        // Mixed Arabic + English search
        final mixedRes = await db.searchQuotesAdvanced(
          rawQuery: 'العمالقة giants',
          languageCode: 'ar',
        );
        expect(mixedRes.map((q) => q.quote.id), [editorialQuote2]);

        // Author search
        final byAuthor = await db.searchQuotesAdvanced(
          rawQuery: 'المتنبي',
          languageCode: 'ar',
        );
        expect(byAuthor.map((q) => q.quote.id), [editorialQuote1]);

        // Category filter + origin filter
        final personalOnly = await db.searchQuotesAdvanced(
          rawQuery: '',
          languageCode: 'ar',
          categoryId: wisdomCatId,
          origin: 'user',
        );
        expect(personalOnly.map((q) => q.quote.id), [userId]);

        final editorialOnly = await db.searchQuotesAdvanced(
          rawQuery: '',
          languageCode: 'ar',
          categoryId: wisdomCatId,
          origin: 'editorial',
        );
        expect(editorialOnly.map((q) => q.quote.id), [editorialQuote1]);
      },
    );

    test(
      'quarantined quotes do NOT appear in pre-populated production DB search',
      () async {
        final dbFile = File('assets/db/quotely_seed.db');
        expect(dbFile.existsSync(), isTrue);

        final tempDir = await Directory.systemTemp.createTemp(
          'quotely_phase3_seed_copy_',
        );
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });
        final tempDbFile = File(
          '${tempDir.path}${Platform.pathSeparator}quotely_seed.db',
        );
        await dbFile.copy(tempDbFile.path);

        final seedDb = AppDatabase(NativeDatabase(tempDbFile));
        try {
          expect(
            await seedDb.searchQuotesAdvanced(
              rawQuery: 'Turn your wounds into wisdom',
              languageCode: 'en',
            ),
            isEmpty,
          );
          expect(
            await seedDb.searchQuotesAdvanced(
              rawQuery: 'ultimate sophistication',
              languageCode: 'en',
            ),
            isEmpty,
          );
          expect(
            await seedDb.searchQuotesAdvanced(
              rawQuery: 'stop questioning curiosity',
              languageCode: 'en',
            ),
            isEmpty,
          );
        } finally {
          await seedDb.close();
        }
      },
    );
  });

  group('Phase 3 Favorites & History Persistence', () {
    test(
      'favorites add, prevent duplicates, filter search, and remove cleanly',
      () async {
        expect(await db.toggleFavorite(editorialQuote1), isTrue);
        // Duplicate insertOrIgnore must not create a second row
        await db
            .into(db.favorites)
            .insert(
              FavoritesCompanion.insert(quoteId: editorialQuote1),
              mode: InsertMode.insertOrIgnore,
            );

        final favs = await db.getFavoriteQuotes(languageCode: 'ar');
        expect(favs.map((q) => q.quote.id), [editorialQuote1]);

        final searchedFavs = await db.getFavoriteQuotes(
          languageCode: 'ar',
          rawQuery: 'المتنبي',
        );
        expect(searchedFavs.map((q) => q.quote.id), [editorialQuote1]);

        expect(await db.toggleFavorite(editorialQuote1), isFalse);
        expect(await db.getFavoriteQuotes(languageCode: 'ar'), isEmpty);
      },
    );

    test(
      'history prevents consecutive duplicates and clears without affecting favorites',
      () async {
        await db.toggleFavorite(editorialQuote1);

        await db.recordQuoteHistory(editorialQuote1);
        await db.recordQuoteHistory(editorialQuote1); // consecutive duplicate
        await db.recordQuoteHistory(editorialQuote2);

        final history = await db.getQuoteHistory(languageCode: 'en');
        expect(history, hasLength(2));
        expect(history.first.details.quote.id, editorialQuote2);

        await db.clearQuoteHistory();
        expect(await db.getQuoteHistory(languageCode: 'en'), isEmpty);
        // Favorites remain untouched
        expect(await db.getFavoriteQuotes(languageCode: 'en'), hasLength(1));
      },
    );
  });

  group('Phase 3 User Quotes Governance & Daily Quote Isolation', () {
    test('rejects blank/whitespace-only quote text after trim', () async {
      await expectLater(
        () => db.createUserQuote(
          originalText: '    ',
          originalLanguage: 'en',
          categoryId: wisdomCatId,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test(
      'creates, edits, searches, and deletes user quotes while protecting editorial quotes',
      () async {
        // 1) Optional author omitted -> personal note, never historical figure
        final qId = await db.createUserQuote(
          originalText: '  Stay curious every morning.  ',
          originalLanguage: 'en',
          categoryId: wisdomCatId,
        );

        final created = await db.getQuoteDetailsById(qId);
        expect(created, isNotNull);
        expect(created!.quote.origin, 'user');
        expect(created.quote.originalText, 'Stay curious every morning.');
        expect(created.quote.attributionStatus, 'personal');
        expect(created.license.code, 'personal_user');
        expect(created.author.nameEn, contains('Personal'));

        // 2) Edit with custom author -> marked unverified personal content
        final updated = await db.updateUserQuote(
          quoteId: qId,
          originalText: 'Quiet consistency builds mastery.',
          originalLanguage: 'en',
          categoryId: scienceCatId,
          authorName: 'A Friend',
          arabicTranslation: 'الاستمرارية الهادئة تصنع الإتقان.',
        );
        expect(updated, isTrue);

        final afterEdit = await db.getQuoteDetailsById(qId);
        expect(afterEdit!.quote.attributionStatus, 'unverified');
        expect(afterEdit.author.nameEn, 'A Friend');
        expect(
          (await db.searchQuotesAdvanced(
            rawQuery: 'الاستمرارية',
            languageCode: 'ar',
          )).map((q) => q.quote.id),
          contains(qId),
        );

        // 3) Editorial quotes cannot be edited or deleted via user quote methods
        await expectLater(
          () => db.updateUserQuote(
            quoteId: editorialQuote1,
            originalText: 'Tampered',
            originalLanguage: 'ar',
            categoryId: wisdomCatId,
          ),
          throwsA(isA<StateError>()),
        );
        await expectLater(
          () => db.deleteUserQuote(editorialQuote1),
          throwsA(isA<StateError>()),
        );

        // 4) Delete user quote cleans up FTS5
        expect(await db.deleteUserQuote(qId), 1);
        expect(
          await db.searchQuotesAdvanced(
            rawQuery: 'الاستمرارية',
            languageCode: 'ar',
          ),
          isEmpty,
        );
      },
    );

    test(
      'adding and deleting user quotes does NOT alter today Daily Quote',
      () async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final service = QuoteSelectionService(
          repository: DriftQuotesRepository(db),
          dailyQuoteStorage: SharedPreferencesDailyQuoteStorage(prefs),
        );

        final today = DateTime(2026, 12, 12, 10, 0);
        final dailyBefore = await service.getDailyQuote(
          languageCode: 'en',
          now: today,
        );
        expect(dailyBefore, isNotNull);

        final userId = await db.createUserQuote(
          originalText: 'Personal reflection today.',
          originalLanguage: 'en',
          arabicTranslation: 'تأمل شخصي اليوم.',
          categoryId: wisdomCatId,
        );

        final dailyAfterAdd = await service.getDailyQuote(
          languageCode: 'en',
          now: today,
        );
        expect(dailyAfterAdd!.quote.id, dailyBefore!.quote.id);

        await db.deleteUserQuote(userId);
        final dailyAfterDelete = await service.getDailyQuote(
          languageCode: 'en',
          now: today,
        );
        expect(dailyAfterDelete!.quote.id, dailyBefore.quote.id);
      },
    );
  });
}
