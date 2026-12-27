import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';

QuoteWithDetails _makeDetails({
  int id = 1,
  required String originalText,
  required String originalLanguage,
  String? arabicTranslation,
  String? englishTranslation,
  String authorAr = 'أبو الطيب المتنبي',
  String authorEn = 'Al-Mutanabbi',
  String categoryAr = 'الحكمة',
  String categoryEn = 'Wisdom',
  String? sourceName = 'Diwan al-Mutanabbi',
  String? sourceNameAr = 'ديوان أبي الطيب المتنبي',
}) {
  return QuoteWithDetails(
    quote: Quote(
      id: id,
      originalText: originalText,
      originalLanguage: originalLanguage,
      arabicTranslation: arabicTranslation,
      englishTranslation: englishTranslation,
      translationStatus: 'reviewed',
      translatorAttribution: 'Editorial',
      authorId: 1,
      categoryId: 1,
      sourceId: sourceName != null ? 1 : null,
      attributionStatus: 'verified',
      licenseId: 1,
      originalWorkRights: 'Public Domain',
      translationRights: 'CC0-1.0',
      licenseEvidence: 'Pre-1928 Classical Work',
      origin: 'editorial',
      searchTextAr: '',
      searchTextEn: '',
      searchTextHi: '',
      createdAt: DateTime(2026),
    ),
    author: Author(id: 1, nameAr: authorAr, nameEn: authorEn),
    category: Category(
      id: 1,
      slug: 'wisdom',
      nameAr: categoryAr,
      nameEn: categoryEn,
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
    source: sourceName != null
        ? Source(
            id: 1,
            sourceName: sourceName,
            sourceNameAr: sourceNameAr,
            licenseId: 1,
          )
        : null,
  );
}

void main() {
  group('QuoteTextResolver — Language & Display Mode Rules', () {
    test('returns null when translation is missing for selected language', () {
      final enOnly = _makeDetails(
        originalText: 'Only English text.',
        originalLanguage: 'en',
        arabicTranslation: null,
      );

      expect(QuoteTextResolver.isEligibleForLanguage(enOnly, 'ar'), isFalse);
      expect(
        QuoteTextResolver.resolve(
          details: enOnly,
          languageCode: 'ar',
          displayMode: QuoteDisplayMode.selectedLanguageOnly,
        ),
        isNull,
      );
    });

    test(
      'originalAndTranslation NEVER duplicates text when originalLanguage == selectedLanguage',
      () {
        final arOriginal = _makeDetails(
          originalText: 'الصبر مفتاح الفرج.',
          originalLanguage: 'ar',
          englishTranslation: 'Patience is the key to relief.',
        );

        final resolvedAr = QuoteTextResolver.resolve(
          details: arOriginal,
          languageCode: 'ar',
          displayMode: QuoteDisplayMode.originalAndTranslation,
        )!;

        expect(resolvedAr.primaryText, 'الصبر مفتاح الفرج.');
        expect(resolvedAr.hasSecondaryOriginal, isFalse);
        expect(resolvedAr.secondaryText, isNull);
      },
    );

    test(
      'originalAndTranslation shows secondary original when languages differ',
      () {
        final arOriginal = _makeDetails(
          originalText: 'الصبر مفتاح الفرج.',
          originalLanguage: 'ar',
          englishTranslation: 'Patience is the key to relief.',
        );

        final resolvedEn = QuoteTextResolver.resolve(
          details: arOriginal,
          languageCode: 'en',
          displayMode: QuoteDisplayMode.originalAndTranslation,
        )!;

        expect(resolvedEn.primaryText, 'Patience is the key to relief.');
        expect(resolvedEn.primaryLanguage, 'en');
        expect(resolvedEn.hasSecondaryOriginal, isTrue);
        expect(resolvedEn.secondaryText, 'الصبر مفتاح الفرج.');
        expect(resolvedEn.secondaryLanguage, 'ar');
        expect(resolvedEn.authorName, 'Al-Mutanabbi');
        expect(resolvedEn.categoryName, 'Wisdom');
      },
    );

    test(
      'formatForSharing uses Arabic sourceNameAr, guillemets, and Unicode BiDi isolates for mixed text',
      () {
        final enOriginal = _makeDetails(
          originalText: 'Knowledge itself is power.',
          originalLanguage: 'en',
          arabicTranslation: 'المعرفة بحد ذاتها قوة.',
          authorAr: 'فرانسيس بيكون',
          authorEn: 'Francis Bacon',
          sourceName: 'Essays',
          sourceNameAr: 'المقالات (فرانسيس بيكون)',
        );

        final resolvedAr = QuoteTextResolver.resolve(
          details: enOriginal,
          languageCode: 'ar',
          displayMode: QuoteDisplayMode.originalAndTranslation,
        )!;

        expect(resolvedAr.sourceName, 'المقالات (فرانسيس بيكون)');

        final formatted = resolvedAr.formatForSharing();
        expect(
          formatted,
          contains(
            '${ResolvedQuoteDisplay.rli}«المعرفة بحد ذاتها قوة.»${ResolvedQuoteDisplay.pdi}',
          ),
        );
        expect(
          formatted,
          contains(
            '${ResolvedQuoteDisplay.lri}“Knowledge itself is power.”${ResolvedQuoteDisplay.pdi}',
          ),
        );
        expect(formatted, contains('فرانسيس بيكون'));
        expect(formatted, contains('المقالات (فرانسيس بيكون)'));
      },
    );
  });
}
