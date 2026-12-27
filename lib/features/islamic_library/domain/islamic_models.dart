import 'package:quotely/core/database/islamic/islamic_database.dart';

/// Surah metadata paired with the exact count of verified verses currently
/// available in `islamic_library.db` (never pretending missing verses exist).
class SurahWithAvailability {
  const SurahWithAvailability({
    required this.surah,
    required this.availableVersesCount,
    required this.availableTafsirCount,
  });

  final QuranSurah surah;
  final int availableVersesCount;
  final int availableTafsirCount;

  bool get hasAnyVerses => availableVersesCount > 0;
  bool get isComplete => availableVersesCount >= surah.ayahCount;
  bool get isPartial =>
      availableVersesCount > 0 && availableVersesCount < surah.ayahCount;
}

/// Tafsir entry paired with its verified [TafsirSource] metadata.
class TafsirEntryWithSource {
  const TafsirEntryWithSource({required this.entry, required this.source});

  final QuranTafsirData entry;
  final TafsirSource source;
}

/// Verified English Quran translation paired with its [QuranTranslationSource].
class QuranTranslationWithSource {
  const QuranTranslationWithSource({required this.entry, required this.source});

  final QuranTranslation entry;
  final QuranTranslationSource source;
}

/// Complete details for a single Quranic Ayah, including Surah metadata,
/// favorite state from `quotely.db`, linked Tafsir entries, and neighbors
/// within the currently available verses of the same Surah.
class AyahDetailBundle {
  const AyahDetailBundle({
    required this.surah,
    required this.verse,
    required this.tafsirEntries,
    this.translations = const [],
    required this.isFavorite,
    required this.availableAyahNumbersInSurah,
  });

  final QuranSurah surah;
  final QuranVerse verse;
  final List<TafsirEntryWithSource> tafsirEntries;
  final List<QuranTranslationWithSource> translations;
  final bool isFavorite;
  final List<int> availableAyahNumbersInSurah;

  int? get previousAvailableAyahNumber {
    final idx = availableAyahNumbersInSurah.indexOf(verse.ayahNumber);
    if (idx <= 0) return null;
    return availableAyahNumbersInSurah[idx - 1];
  }

  int? get nextAvailableAyahNumber {
    final idx = availableAyahNumbersInSurah.indexOf(verse.ayahNumber);
    if (idx < 0 || idx >= availableAyahNumbersInSurah.length - 1) return null;
    return availableAyahNumbersInSurah[idx + 1];
  }
}

/// Quran search result uniting the matched verse with its Surah metadata.
class QuranVerseSearchResult {
  const QuranVerseSearchResult({required this.surah, required this.verse});

  final QuranSurah surah;
  final QuranVerse verse;
}

/// Atomic unit combining an immutable Uthmani Quranic verse with ONLY the
/// verified Tafsir entries explicitly linked to `(verse.surahId, verse.ayahNumber)`.
class AyahWithTafsirPair {
  AyahWithTafsirPair({
    required this.surah,
    required this.verse,
    required this.tafsirEntries,
    this.translations = const [],
    required this.isFavorite,
  }) : assert(
         surah.id == verse.surahId,
         'Surah ID mismatch: ${surah.id} != ${verse.surahId}',
       ),
       assert(
         tafsirEntries.every(
           (t) =>
               t.entry.surahId == verse.surahId &&
               t.entry.ayahNumber == verse.ayahNumber,
         ),
         'Every Tafsir entry MUST belong to the exact same (surahId, ayahNumber).',
       );

  final QuranSurah surah;
  final QuranVerse verse;
  final List<TafsirEntryWithSource> tafsirEntries;
  final List<QuranTranslationWithSource> translations;
  final bool isFavorite;

  bool get hasTafsir => tafsirEntries.isNotEmpty;
  bool get hasMultipleTafsirSources => tafsirEntries.length > 1;
  bool get hasTranslations => translations.isNotEmpty;

  AyahWithTafsirPair copyWith({bool? isFavorite}) {
    return AyahWithTafsirPair(
      surah: surah,
      verse: verse,
      tafsirEntries: tafsirEntries,
      translations: translations,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Honest summary of what is currently verified and bundled in `islamic_library.db`.
class IslamicLibraryOverviewStats {
  const IslamicLibraryOverviewStats({
    required this.totalSurahs,
    required this.totalCanonicalAyat,
    required this.availableVersesCount,
    required this.surahsWithVersesCount,
    required this.tafsirSourcesCount,
    required this.availableTafsirCount,
    required this.hadithCount,
    required this.wisdomCount,
    required this.adhkarCount,
  });

  final int totalSurahs;
  final int totalCanonicalAyat;
  final int availableVersesCount;
  final int surahsWithVersesCount;
  final int tafsirSourcesCount;
  final int availableTafsirCount;
  final int hadithCount;
  final int wisdomCount;
  final int adhkarCount;
}
