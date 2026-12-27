import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/data/daily_quote_storage.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_selection_service.dart';

class _MockQuotesRepository extends Mock implements QuotesRepository {}

class _MockDailyQuoteStorage extends Mock implements DailyQuoteStorage {}

QuoteWithDetails _stubQuote(int id, {String? ar, String? en}) {
  return QuoteWithDetails(
    quote: Quote(
      id: id,
      originalText: en ?? ar ?? 'Text $id',
      originalLanguage: en != null ? 'en' : 'ar',
      arabicTranslation: en != null ? ar : null,
      englishTranslation: en == null ? en : null,
      translationStatus: 'reviewed',
      authorId: 1,
      categoryId: 1,
      attributionStatus: 'verified',
      licenseId: 1,
      originalWorkRights: 'Public Domain',
      translationRights: 'CC0-1.0',
      licenseEvidence: 'Pre-1928',
      origin: 'editorial',
      searchTextAr: '',
      searchTextEn: '',
      searchTextHi: '',
      createdAt: DateTime(2026),
    ),
    author: const Author(id: 1, nameAr: 'مؤلف', nameEn: 'Author'),
    category: const Category(
      id: 1,
      slug: 'wisdom',
      nameAr: 'الحكمة',
      nameEn: 'Wisdom',
      icon: 'auto_awesome',
      isActive: true,
      sortOrder: 4,
    ),
    license: const License(
      id: 1,
      code: 'public_domain',
      name: 'Public Domain',
      allowsRedistribution: true,
      requiresAttribution: true,
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const DailyQuoteRecord(localDate: '2026-01-01', quoteId: 1),
    );
  });

  group('QuoteSelectionService — Isolated Mock Tests (Mocktail)', () {
    test(
      'delegates language filtering to repository and excludes previous quote',
      () async {
        final repo = _MockQuotesRepository();
        final storage = _MockDailyQuoteStorage();
        final q1 = _stubQuote(1, en: 'One', ar: 'واحد');
        final q2 = _stubQuote(2, en: 'Two', ar: 'اثنان');

        when(
          () => repo.getEligibleQuotesForLanguage('en'),
        ).thenAnswer((_) async => [q1, q2]);

        final service = QuoteSelectionService(
          repository: repo,
          dailyQuoteStorage: storage,
          random: Random(0),
        );

        final picked = await service.pickRandomQuote(
          languageCode: 'en',
          excludeQuoteId: 1,
        );

        expect(picked?.quote.id, 2);
        verify(() => repo.getEligibleQuotesForLanguage('en')).called(1);
      },
    );

    test(
      'persists daily quote on first call for a date via DailyQuoteStorage',
      () async {
        final repo = _MockQuotesRepository();
        final storage = _MockDailyQuoteStorage();
        final q1 = _stubQuote(10, en: 'Daily One', ar: 'يومي واحد');

        when(() => storage.read()).thenReturn(null);
        when(() => storage.write(any())).thenAnswer((_) async {});
        when(
          () => repo.getEligibleQuotesForLanguage('en'),
        ).thenAnswer((_) async => [q1]);

        final service = QuoteSelectionService(
          repository: repo,
          dailyQuoteStorage: storage,
        );

        final daily = await service.getDailyQuote(
          languageCode: 'en',
          now: DateTime(2026, 12, 11),
        );

        expect(daily?.quote.id, 10);
        verify(() => storage.write(any())).called(1);
      },
    );
  });
}
