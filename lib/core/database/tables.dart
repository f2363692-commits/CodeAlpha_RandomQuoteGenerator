import 'package:drift/drift.dart';

/// Content licenses governing redistribution and attribution.
class Licenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get url => text().nullable()();
  BoolColumn get allowsRedistribution =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get requiresAttribution =>
      boolean().withDefault(const Constant(true))();
}

/// Bibliographic and web sources for editorial quotations.
class Sources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sourceName => text()();
  TextColumn get sourceNameAr => text().nullable()();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get bibliographicReference => text().nullable()();
  IntColumn get licenseId => integer().references(Licenses, #id)();
}

/// Bilingual quotation categories (15 initial SRS categories).
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get icon => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Bilingual author profiles.
class Authors extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameAr => text()();
  TextColumn get nameEn => text()();
  TextColumn get biographyAr => text().nullable()();
  TextColumn get biographyEn => text().nullable()();
  TextColumn get sourceReference => text().nullable()();
}

/// Unified quotation table for both editorial and user-created quotes.
///
/// `origin`: `'editorial'` | `'user'`
/// `originalLanguage`: `'ar'` | `'en'`
/// `translationStatus`: `'native'` | `'reviewed'` | `'untranslated'` | `'user_provided'`
/// `attributionStatus`: `'verified'` | `'attributed'` | `'traditional'` | `'unverified'` | `'personal'`
@TableIndex(name: 'idx_quotes_original_language', columns: {#originalLanguage})
@TableIndex(name: 'idx_quotes_category_id', columns: {#categoryId})
@TableIndex(name: 'idx_quotes_author_id', columns: {#authorId})
@TableIndex(name: 'idx_quotes_origin', columns: {#origin})
@TableIndex(
  name: 'idx_quotes_attribution_status',
  columns: {#attributionStatus},
)
class Quotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get originalText => text()();
  TextColumn get originalLanguage => text()();
  TextColumn get arabicTranslation => text().nullable()();
  TextColumn get englishTranslation => text().nullable()();
  TextColumn get translationStatus =>
      text().withDefault(const Constant('reviewed'))();
  TextColumn get translatorAttribution => text().nullable()();
  IntColumn get authorId => integer().references(Authors, #id)();
  IntColumn get categoryId => integer().references(Categories, #id)();
  IntColumn get sourceId => integer().nullable().references(Sources, #id)();
  TextColumn get attributionStatus =>
      text().withDefault(const Constant('verified'))();
  IntColumn get licenseId => integer().references(Licenses, #id)();
  TextColumn get originalWorkRights => text().withDefault(const Constant(''))();
  TextColumn get translationRights => text().withDefault(const Constant(''))();
  TextColumn get licenseEvidence => text().withDefault(const Constant(''))();
  TextColumn get origin => text().withDefault(const Constant('editorial'))();
  TextColumn get searchTextAr => text().withDefault(const Constant(''))();
  TextColumn get searchTextEn => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Persisted user favorites (unified for editorial and user quotes).
@TableIndex(name: 'idx_favorites_created_at', columns: {#createdAt})
class Favorites extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get quoteId =>
      integer().unique().references(Quotes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Local history of displayed quotations.
@TableIndex(name: 'idx_quote_history_quote_id', columns: {#quoteId})
@TableIndex(name: 'idx_quote_history_displayed_at', columns: {#displayedAt})
class QuoteHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get quoteId =>
      integer().references(Quotes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get displayedAt =>
      dateTime().withDefault(currentDateAndTime)();
}
