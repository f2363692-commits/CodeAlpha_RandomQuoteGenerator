import 'package:drift/drift.dart';

/// Licensing terms governing redistribution and attribution of Islamic datasets.
class IslamicLicenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get url => text().nullable()();
  BoolColumn get allowsRedistribution =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get requiresAttribution =>
      boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}

/// Verified provenance registry for every Islamic dataset bundled in
/// `islamic_library.db`.
class IslamicSources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get authorAr => text().nullable()();
  TextColumn get authorEn => text().nullable()();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get bibliographicReference => text().nullable()();
  IntColumn get licenseId => integer().references(IslamicLicenses, #id)();
  TextColumn get datasetVersion => text().withDefault(const Constant('1.0'))();
  TextColumn get downloadDate => text().nullable()();
  TextColumn get verificationStatus =>
      text().withDefault(const Constant('verified'))();
}

/// The 114 Surahs of the Holy Quran.
@TableIndex(
  name: 'idx_quran_surahs_revelation_type',
  columns: {#revelationType},
)
class QuranSurahs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahNumber => integer().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get transliterationEn => text()();
  IntColumn get ayahCount => integer()();
  TextColumn get revelationType => text()(); // meccan | medinan | disputed
  IntColumn get revelationOrder => integer().nullable()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
}

/// Immutable Quranic verses.
///
/// `textUthmani` is NEVER modified or normalized.
/// `searchTextAr` is a derived normalized copy used strictly for local search.
@TableIndex(name: 'idx_quran_verses_surah_id', columns: {#surahId})
@TableIndex(name: 'idx_quran_verses_juz_number', columns: {#juzNumber})
@TableIndex(name: 'idx_quran_verses_page_number', columns: {#pageNumber})
class QuranVerses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer().references(QuranSurahs, #id)();
  IntColumn get ayahNumber => integer()();
  TextColumn get textUthmani => text()();
  TextColumn get textImlaei => text().nullable()();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();
  IntColumn get juzNumber => integer().nullable()();
  IntColumn get hizbNumber => integer().nullable()();
  IntColumn get pageNumber => integer().nullable()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surahId, ayahNumber},
  ];
}

/// Verified Quran Tafsir books / editions.
class TafsirSources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get scholarAr => text()();
  TextColumn get scholarEn => text()();
  TextColumn get bookTitleAr => text()();
  BoolColumn get isSummary => boolean().withDefault(const Constant(false))();
  TextColumn get version => text().nullable()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
}

/// Verified English/multilingual Quran translation editions (e.g. QuranEnc
/// Rowwad Translation Center, Saheeh International).
class QuranTranslationSources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get translatorAr => text()();
  TextColumn get translatorEn => text()();
  TextColumn get languageCode => text().withDefault(const Constant('en'))();
  TextColumn get version => text().nullable()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
}

/// Immutable Quranic meaning translations linked by `(translationSourceId, surahId, ayahNumber)`.
@TableIndex(
  name: 'idx_quran_translations_surah_ayah',
  columns: {#surahId, #ayahNumber},
)
class QuranTranslations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get translationSourceId =>
      integer().references(QuranTranslationSources, #id)();
  IntColumn get surahId => integer().references(QuranSurahs, #id)();
  IntColumn get ayahNumber => integer()();
  TextColumn get translationText => text()();
  TextColumn get footnotes => text().nullable()();
  TextColumn get searchTextEn => text().withDefault(const Constant(''))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {translationSourceId, surahId, ayahNumber},
  ];
}

/// Tafsir entries strictly separated from `quran_verses` and linked by
/// `(tafsirSourceId, surahId, ayahNumber)`.
@TableIndex(
  name: 'idx_quran_tafsir_surah_ayah',
  columns: {#surahId, #ayahNumber},
)
@TableIndex(name: 'idx_quran_tafsir_source_id', columns: {#tafsirSourceId})
class QuranTafsir extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tafsirSourceId => integer().references(TafsirSources, #id)();
  IntColumn get surahId => integer().references(QuranSurahs, #id)();
  IntColumn get ayahNumber => integer()();
  TextColumn get tafsirText => text()();
  TextColumn get volume => text().nullable()();
  TextColumn get pageNumber => text().nullable()();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {tafsirSourceId, surahId, ayahNumber},
  ];
}

/// Classical Hadith collections (e.g., Sahih al-Bukhari, Sahih Muslim, Sunan).
class HadithBooks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get authorAr => text()();
  TextColumn get authorEn => text()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
}

/// Prophetic Hadith entries keeping Matn (`hadithTextAr`) strictly separated
/// from `takhrijAr`, scholarly gradings, and explanations.
@TableIndex(name: 'idx_hadith_book_id', columns: {#bookId})
class HadithEntries extends Table {
  @override
  String get tableName => 'hadith';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(HadithBooks, #id)();
  TextColumn get hadithNumber => text()();
  TextColumn get chapterAr => text().nullable()();
  TextColumn get chapterEn => text().nullable()();
  TextColumn get narratorAr => text().nullable()();
  TextColumn get narratorEn => text().nullable()();
  TextColumn get hadithTextAr => text()();
  TextColumn get hadithTextEn => text().nullable()();
  TextColumn get titleAr => text().nullable()();
  TextColumn get titleEn => text().nullable()();
  TextColumn get explanationAr => text().nullable()();
  TextColumn get explanationEn => text().nullable()();
  TextColumn get referenceAr => text().nullable()();
  TextColumn get takhrijAr => text().nullable()();
  TextColumn get translationStatus =>
      text().withDefault(const Constant('untranslated'))();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();
  TextColumn get searchTextEn => text().withDefault(const Constant(''))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {bookId, hadithNumber},
  ];
}

/// Scholarly Hadith gradings with mandatory attribution (`gradedByAr`).
///
/// If a Hadith has no row here, the UI displays «لم يتم التحقق من الدرجة».
@TableIndex(name: 'idx_hadith_gradings_hadith_id', columns: {#hadithId})
class HadithGradings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get hadithId =>
      integer().references(HadithEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get gradeAr => text()();
  TextColumn get gradeEn => text().nullable()();
  TextColumn get gradedByAr => text()();
  TextColumn get gradedByEn => text().nullable()();
  TextColumn get gradingSourceRef => text().nullable()();
  BoolColumn get isVerified => boolean().withDefault(const Constant(true))();
}

/// Verified classical Hadith explanations separated from the Hadith Matn.
@TableIndex(name: 'idx_hadith_explanations_hadith_id', columns: {#hadithId})
class HadithExplanations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get hadithId =>
      integer().references(HadithEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get explanationTextAr => text()();
  TextColumn get scholarAr => text()();
  TextColumn get bookTitleAr => text()();
  TextColumn get volumePage => text().nullable()();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
}

/// Thematic categories for Islamic Wisdom sayings.
class IslamicWisdomCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get icon => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Verified sayings of Companions, Imams, and classical scholars.
@TableIndex(name: 'idx_islamic_sayings_category_id', columns: {#categoryId})
@TableIndex(
  name: 'idx_islamic_sayings_attribution_status',
  columns: {#attributionStatus},
)
class IslamicSayings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId =>
      integer().references(IslamicWisdomCategories, #id)();
  TextColumn get sayingTextAr => text()();
  TextColumn get sayingTextEn => text().nullable()();
  TextColumn get speakerAr => text().nullable()();
  TextColumn get speakerEn => text().nullable()();
  TextColumn get bookTitleAr => text().nullable()();
  TextColumn get volumePage => text().nullable()();
  TextColumn get attributionStatus => text().withDefault(
    const Constant('verified'),
  )(); // verified | attributed | unverified
  TextColumn get translationStatus =>
      text().withDefault(const Constant('untranslated'))();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();
  TextColumn get searchTextEn => text().withDefault(const Constant(''))();
}

/// Categories for Adhkar & Duas (9 structured sections).
class AdhkarCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get icon => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Verified Adhkar and Quranic/Prophetic Duas with optional established
/// repetition count (`repeatCount` is null when not established in Sunnah).
@TableIndex(name: 'idx_adhkar_category_id', columns: {#categoryId})
class AdhkarEntries extends Table {
  @override
  String get tableName => 'adhkar';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(AdhkarCategories, #id)();
  TextColumn get textAr => text()();
  TextColumn get textEn => text().nullable()();
  TextColumn get sourceAr => text()();
  TextColumn get sourceEn => text().nullable()();
  TextColumn get takhrijAr => text().nullable()();
  TextColumn get hadithGradeAr => text().nullable()();
  IntColumn get repeatCount => integer().nullable()();
  TextColumn get occasionAr => text().nullable()();
  TextColumn get briefNoteAr => text().nullable()();
  TextColumn get translationStatus =>
      text().withDefault(const Constant('untranslated'))();
  IntColumn get sourceId => integer().references(IslamicSources, #id)();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();
  TextColumn get searchTextEn => text().withDefault(const Constant(''))();
}

/// Canonical editorial topics uniting Quranic Ayat, Tafsir, Hadith, Islamic
/// Wisdom, and verified general quotes strictly by shared meaning.
class IslamicTopics extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get icon => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Editorially reviewed thematic links connecting a Quranic verse (`verseId`)
/// to a verified Wisdom saying, Hadith, another Quranic verse, or editorial
/// Quotely quote, always with an explicit meaning-based justification.
@TableIndex(name: 'idx_thematic_links_verse_id', columns: {#verseId})
@TableIndex(name: 'idx_thematic_links_topic_id', columns: {#topicId})
@TableIndex(
  name: 'idx_thematic_links_target',
  columns: {#targetType, #targetId},
)
class ThematicLinks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get topicId => integer().references(IslamicTopics, #id)();
  IntColumn get verseId => integer().references(QuranVerses, #id)();
  TextColumn get targetType => text()(); // wisdom | hadith | quran | quote
  IntColumn get targetId => integer()();
  TextColumn get relationReasonAr => text()();
  TextColumn get relationReasonEn => text()();
  TextColumn get reviewStatus =>
      text().withDefault(const Constant('verified'))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {verseId, targetType, targetId},
  ];
}
