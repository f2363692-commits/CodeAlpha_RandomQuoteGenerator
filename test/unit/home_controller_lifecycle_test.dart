import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/home/presentation/home_controller.dart';
import 'package:quotely/features/quotes/data/daily_quote_storage.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_selection_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late DriftQuotesRepository repository;
  late SharedPreferences prefs;
  late SharedPreferencesDailyQuoteStorage storage;
  late int licId;
  late int catId;
  late int authorId;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    storage = SharedPreferencesDailyQuoteStorage(prefs);
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftQuotesRepository(db);

    licId = await db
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
        .insert(AuthorsCompanion.insert(nameAr: 'أرسطو', nameEn: 'Aristotle'));

    for (var i = 1; i <= 8; i++) {
      await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: 'Classical quote $i',
          originalLanguage: 'en',
          arabicTranslation: Value('اقتباس كلاسيكي $i'),
          authorId: authorId,
          categoryId: catId,
          licenseId: licId,
        ),
      );
    }
  });

  tearDown(() async {
    await db.close();
  });

  group('HomeController — AppLifecycleState.resumed Daily Quote Behavior', () {
    test(
      'preserves Daily Quote on same-day resume even after new quotes are inserted',
      () async {
        final service = QuoteSelectionService(
          repository: repository,
          dailyQuoteStorage: storage,
        );
        final controller = HomeController(
          selectionService: service,
          repository: repository,
          initialLanguageCode: 'en',
        );

        final dayOneMorning = DateTime(2026, 12, 11, 8, 0);
        await controller.loadInitial(now: dayOneMorning);
        final morningDailyId = controller.state.value!.dailyQuote!.quote.id;

        // Insert new quotes mid-day
        await db.insertQuoteWithSearch(
          QuotesCompanion.insert(
            originalText: 'Newly added mid-day quote',
            originalLanguage: 'en',
            arabicTranslation: const Value('اقتباس مضاف منتصف اليوم'),
            authorId: authorId,
            categoryId: catId,
            licenseId: licId,
          ),
        );

        // Simulate AppLifecycleState.resumed later the same local day
        await controller.refreshDailyQuoteIfNeeded(
          now: DateTime(2026, 12, 11, 21, 45),
        );

        expect(controller.state.value!.dailyQuote!.quote.id, morningDailyId);
        expect(storage.read()!.localDate, '2026-12-11');
        controller.dispose();
      },
    );

    test(
      'refreshes Daily Quote on resume after local date rollover (midnight / timezone shift)',
      () async {
        final service = QuoteSelectionService(
          repository: repository,
          dailyQuoteStorage: storage,
        );
        final controller = HomeController(
          selectionService: service,
          repository: repository,
          initialLanguageCode: 'en',
        );

        await controller.loadInitial(now: DateTime(2026, 12, 11, 23, 55));
        expect(storage.read()!.localDate, '2026-12-11');

        // Simulate AppLifecycleState.resumed after midnight on the next local day
        await controller.refreshDailyQuoteIfNeeded(
          now: DateTime(2026, 12, 12, 0, 5),
        );

        expect(storage.read()!.localDate, '2026-12-12');
        expect(
          controller.state.value!.dailyQuote!.quote.id,
          storage.read()!.quoteId,
        );
        controller.dispose();
      },
    );
  });
}
