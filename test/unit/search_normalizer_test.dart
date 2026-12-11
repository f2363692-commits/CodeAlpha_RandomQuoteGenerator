import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';

void main() {
  group('SearchNormalizer — Arabic & Mixed Text Normalization', () {
    test(
      'removes Arabic diacritics (tashkeel) and tatweel without mutating input',
      () {
        const original = 'الْعِلْمُ نُورٌ وَالْجَهْلُ ظَـلَامٌ';
        final normalized = SearchNormalizer.normalizeArabic(original);

        // Original constant remains intact; normalized strips tashkeel & tatweel.
        expect(original, 'الْعِلْمُ نُورٌ وَالْجَهْلُ ظَـلَامٌ');
        expect(normalized, 'العلم نور والجهل ظلام');
      },
    );

    test('unifies Alef forms (أ, إ, آ, ٱ -> ا)', () {
      expect(
        SearchNormalizer.normalizeArabic('أمل إرادة آمال ٱسم'),
        'امل ارادة امال اسم',
      );
      expect(SearchNormalizer.normalizeArabic('الإِنْسَانُ'), 'الانسان');
    });

    test('supports Alef Maksura normalization (ى -> ي)', () {
      expect(
        SearchNormalizer.normalizeArabic('مُصْطَفَى على مرمى'),
        'مصطفي علي مرمي',
      );
    });

    test('handles Hamza variations (ؤ -> و, ئ -> ي, standalone ء)', () {
      expect(
        SearchNormalizer.normalizeArabic('مُؤْمِن رَئِيس شَيْء'),
        'مومن رييس شي',
      );
    });

    test('does NOT blindly replace Ta Marbuta (ة) with Ha (ه)', () {
      final hikma = SearchNormalizer.normalizeArabic('الْحِكْمَةُ');
      final madrasa = SearchNormalizer.normalizeArabic('مَدْرَسَة');
      final withHa = SearchNormalizer.normalizeArabic('مدرسه');

      expect(hikma, 'الحكمة');
      expect(madrasa, 'مدرسة');
      expect(madrasa, isNot(equals(withHa)));
    });

    test('normalizes English text to lowercase and strips punctuation', () {
      expect(
        SearchNormalizer.normalizeEnglish('  "Knowledge is Power!" — Bacon  '),
        'knowledge is power bacon',
      );
    });

    test('supports mixed Arabic and English text in one pass', () {
      final normalized = SearchNormalizer.normalizeMixed(
        'الْحِكْمَةُ (Wisdom) وَالأَمَلُ — Hope!',
      );
      expect(normalized, 'الحكمة wisdom والامل hope');
    });

    test('builds safe FTS5 prefix query from mixed input', () {
      final query = SearchNormalizer.buildFtsQuery('الإنسان "Success"');
      expect(query, '"الانسان"* "success"*');
      expect(SearchNormalizer.buildFtsQuery('   '), isEmpty);
    });
  });
}
