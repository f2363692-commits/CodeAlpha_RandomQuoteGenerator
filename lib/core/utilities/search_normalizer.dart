/// Text normalization utilities for Arabic and English local search.
///
/// Rules enforced by Quotely specification:
/// - Never modifies original stored quote text; used solely for search columns
///   and user search queries.
/// - Removes Arabic diacritics (tashkeel) and tatweel (kashida).
/// - Unifies Alef forms (أ, إ, آ, ٱ -> ا).
/// - Supports Alef Maksura normalization (ى -> ي) for consistent Arabic lookup.
/// - Normalizes Hamza-on-carrier forms (ؤ -> و, ئ -> ي) and strips standalone ء
///   only when appropriate, keeping word stems searchable.
/// - Does NOT blindly replace Ta Marbuta (ة) with Ha (ه).
/// - Supports mixed Arabic and English text.
class SearchNormalizer {
  SearchNormalizer._();

  // Arabic diacritics (Fathatan through Sukun, Superscript Alef, etc.)
  static final RegExp _arabicDiacritics = RegExp(
    r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]',
  );

  // Tatweel / Kashida
  static final RegExp _tatweel = RegExp(r'\u0640');

  // Alef variants: أ (0623), إ (0625), آ (0622), ٱ (0671)
  static final RegExp _alefVariants = RegExp(r'[أإآٱ]');

  // Punctuation / symbols to turn into spaces for clean FTS tokenization
  // Keep \p{M} so Devanagari vowel marks/virama remain attached to letters.
  static final RegExp _punctuation = RegExp(
    r'[^\p{L}\p{M}\p{N}\s]',
    unicode: true,
  );

  static final RegExp _multiWhitespace = RegExp(r'\s+');

  /// Normalizes Arabic text for search indexing and querying.
  ///
  /// Preserves Ta Marbuta (`ة`) distinct from Ha (`ه`).
  static String normalizeArabic(String input) {
    if (input.trim().isEmpty) return '';

    var result = input
        .replaceAll(_arabicDiacritics, '')
        .replaceAll(_tatweel, '')
        .replaceAll(_alefVariants, 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي')
        .replaceAll('ء', '');

    // Preserve ة (Ta Marbuta) intact — do NOT replace with ه.
    result = result
        .toLowerCase()
        .replaceAll(_punctuation, ' ')
        .replaceAll(_multiWhitespace, ' ')
        .trim();

    return result;
  }

  /// Normalizes English (and Latin) text for search indexing and querying.
  static String normalizeEnglish(String input) {
    if (input.trim().isEmpty) return '';

    return input
        .toLowerCase()
        .replaceAll(_punctuation, ' ')
        .replaceAll(_multiWhitespace, ' ')
        .trim();
  }

  /// Normalizes mixed Arabic and English text cleanly in a single pass.
  static String normalizeMixed(String input) {
    return normalizeArabic(input);
  }

  /// Normalizes Uthmani Quranic text strictly for derived search columns and
  /// user search queries. NEVER used to overwrite stored `text_uthmani`.
  ///
  /// Handles Quranic pause marks, small high signs, superscript dagger alef,
  /// and Alif Wasla while preserving Ta Marbuta (`ة`) distinct from Ha (`ه`).
  static String normalizeQuranSearch(String input) {
    if (input.trim().isEmpty) return '';
    final cleaned = input
        .replaceAll('\u0671', 'ا') // Alif Wasla -> Alef
        .replaceAll('\u0670', '') // Superscript Alef (dagger alef)
        .replaceAll(RegExp(r'[\u06D6-\u06ED]'), '') // Quranic annotation signs
        .replaceAll(RegExp(r'[\u06DF-\u06E8]'), '');
    return normalizeArabic(cleaned);
  }

  /// Builds a safe FTS5 MATCH prefix query from a raw user query string.
  ///
  /// Example: `"الإنسان success"` -> `"الانسان* success*"`.
  static String buildFtsQuery(String rawQuery) {
    final normalized = normalizeMixed(rawQuery);
    if (normalized.isEmpty) return '';

    final tokens = normalized
        .split(' ')
        .where((token) => token.isNotEmpty)
        .map((token) => '"${token.replaceAll('"', '')}"*')
        .toList();

    return tokens.join(' ');
  }
}
