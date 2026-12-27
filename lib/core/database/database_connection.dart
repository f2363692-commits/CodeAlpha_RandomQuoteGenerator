import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

const String kSeedDbAssetPath = 'assets/db/quotely_seed.db';
const String kLocalDbFileName = 'quotely.db';
const String kLocalSeedVersionFile = 'quotely_seed.version';
const int kBundledQuotesSeedVersion = 13;

/// Opens the persistent offline-first SQLite database.
///
/// - On first launch, copies `assets/db/quotely_seed.db`.
/// - On app upgrades (`installedSeedVersion < kBundledQuotesSeedVersion`),
///   merges newly added editorial quotes, authors, sources, and Hindi/English
///   metadata into the existing `quotely.db` **without touching** user quotes,
///   favorites, or reading history.
LazyDatabase openQuotelyDatabase() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, kLocalDbFileName));
    final versionFile = File(p.join(dbFolder.path, kLocalSeedVersionFile));

    var installedVersion = 0;
    if (await versionFile.exists()) {
      installedVersion =
          int.tryParse((await versionFile.readAsString()).trim()) ?? 0;
    }

    if (!await file.exists()) {
      try {
        final blob = await rootBundle.load(kSeedDbAssetPath);
        final bytes = blob.buffer.asUint8List(
          blob.offsetInBytes,
          blob.lengthInBytes,
        );
        await file.parent.create(recursive: true);
        await file.writeAsBytes(bytes, flush: true);
        await versionFile.writeAsString(
          '$kBundledQuotesSeedVersion',
          flush: true,
        );
      } catch (_) {
        // Test environment without bundled asset: Drift creates empty schema.
      }
    } else if (installedVersion < kBundledQuotesSeedVersion) {
      await _mergeUpdatedSeedSafely(file, dbFolder, versionFile);
    }

    return NativeDatabase.createInBackground(file);
  });
}

Future<void> _mergeUpdatedSeedSafely(
  File localDbFile,
  Directory dbFolder,
  File versionFile,
) async {
  final stagingFile = File(p.join(dbFolder.path, 'quotely_seed_staging.db'));
  try {
    final blob = await rootBundle.load(kSeedDbAssetPath);
    final bytes = blob.buffer.asUint8List(
      blob.offsetInBytes,
      blob.lengthInBytes,
    );
    await stagingFile.writeAsBytes(bytes, flush: true);

    mergeSeedFileIntoLocalDb(
      localDbPath: localDbFile.path,
      seedDbPath: stagingFile.path,
    );

    await versionFile.writeAsString('$kBundledQuotesSeedVersion', flush: true);
  } catch (_) {
    // Non-fatal fallback: keep existing user DB intact.
  } finally {
    if (await stagingFile.exists()) {
      await stagingFile.delete();
    }
  }
}

/// Safely merges editorial seed data from [seedDbPath] into [localDbPath]
/// using correlated scalar lookups (`LIMIT 1`) so duplicate author/source rows
/// in older databases can never multiply quotes, and cleans up any prior
/// duplicate editorial rows while preserving all user quotes, favorites, and
/// reading history.
@visibleForTesting
void mergeSeedFileIntoLocalDb({
  required String localDbPath,
  required String seedDbPath,
}) {
  final db = sqlite.sqlite3.open(localDbPath);
  try {
    final authorCols = db
        .select('PRAGMA table_info(authors)')
        .map((r) => r['name'] as String)
        .toSet();
    if (!authorCols.contains('name_hi')) {
      db.execute('ALTER TABLE authors ADD COLUMN name_hi TEXT NULL;');
    }
    if (!authorCols.contains('nationality')) {
      db.execute('ALTER TABLE authors ADD COLUMN nationality TEXT NULL;');
    }

    final quoteCols = db
        .select('PRAGMA table_info(quotes)')
        .map((r) => r['name'] as String)
        .toSet();
    if (!quoteCols.contains('hindi_text')) {
      db.execute('ALTER TABLE quotes ADD COLUMN hindi_text TEXT NULL;');
    }
    if (!quoteCols.contains('search_text_hi')) {
      db.execute(
        "ALTER TABLE quotes ADD COLUMN search_text_hi TEXT NOT NULL DEFAULT '';",
      );
    }

    final catCols = db
        .select('PRAGMA table_info(categories)')
        .map((r) => r['name'] as String)
        .toSet();
    if (!catCols.contains('name_hi')) {
      db.execute('ALTER TABLE categories ADD COLUMN name_hi TEXT NULL;');
    }
    if (!catCols.contains('description_ar')) {
      db.execute('ALTER TABLE categories ADD COLUMN description_ar TEXT NULL;');
    }
    if (!catCols.contains('description_en')) {
      db.execute('ALTER TABLE categories ADD COLUMN description_en TEXT NULL;');
    }
    if (!catCols.contains('description_hi')) {
      db.execute('ALTER TABLE categories ADD COLUMN description_hi TEXT NULL;');
    }
    if (!catCols.contains('parent_id')) {
      db.execute('ALTER TABLE categories ADD COLUMN parent_id INTEGER NULL;');
    }
    if (!catCols.contains('is_active')) {
      db.execute(
        'ALTER TABLE categories ADD COLUMN is_active INTEGER NOT NULL DEFAULT 1;',
      );
    }
    db.execute('''
      CREATE TABLE IF NOT EXISTS quote_categories (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        quote_id INTEGER NOT NULL REFERENCES quotes(id) ON DELETE CASCADE,
        category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
        confidence REAL NOT NULL DEFAULT 1.0,
        assignment_method TEXT NOT NULL DEFAULT 'semantic_rules',
        review_status TEXT NOT NULL DEFAULT 'approved',
        UNIQUE(quote_id, category_id)
      );
    ''');
    db.execute(
      'CREATE INDEX IF NOT EXISTS idx_quote_categories_quote_id ON quote_categories (quote_id);',
    );
    db.execute(
      'CREATE INDEX IF NOT EXISTS idx_quote_categories_category_id ON quote_categories (category_id);',
    );

    // 1. Remap favorites & history if prior upgrade created duplicate editorial rows,
    //    then remove duplicate editorial rows keeping MIN(id) per original_text.
    db.execute('''
      INSERT OR IGNORE INTO main.favorites (quote_id, created_at)
      SELECT (
        SELECT MIN(mq2.id) FROM main.quotes mq2
        WHERE mq2.origin = 'editorial' AND mq2.original_text = mq.original_text
      ), f.created_at
      FROM main.favorites f
      JOIN main.quotes mq ON mq.id = f.quote_id
      WHERE mq.origin = 'editorial';
    ''');
    db.execute('''
      UPDATE main.quote_history
      SET quote_id = COALESCE((
        SELECT MIN(mq2.id) FROM main.quotes mq2
        JOIN main.quotes mq ON mq.id = main.quote_history.quote_id
        WHERE mq.origin = 'editorial' AND mq2.origin = 'editorial' AND mq2.original_text = mq.original_text
      ), quote_id);
    ''');
    db.execute('''
      DELETE FROM main.quotes
      WHERE origin = 'editorial'
        AND id NOT IN (
          SELECT MIN(id) FROM main.quotes WHERE origin = 'editorial' GROUP BY original_text
        );
    ''');

    final escaped = seedDbPath.replaceAll("'", "''");
    db.execute("ATTACH DATABASE '$escaped' AS seed;");
    try {
      db.execute('BEGIN IMMEDIATE;');
      db.execute(
        'CREATE INDEX IF NOT EXISTS idx_merge_authors_name_en ON authors (name_en);',
      );
      db.execute(
        'CREATE INDEX IF NOT EXISTS idx_merge_sources_name ON sources (source_name);',
      );
      db.execute(
        'CREATE INDEX IF NOT EXISTS idx_merge_quotes_orig_text ON quotes (original_text);',
      );
      db.execute('''
        INSERT OR IGNORE INTO main.licenses (code, name, url, allows_redistribution, requires_attribution)
        SELECT code, name, url, allows_redistribution, requires_attribution FROM seed.licenses;
      ''');
      db.execute('''
        INSERT OR IGNORE INTO main.categories (
          slug, name_ar, name_en, name_hi, description_ar, description_en, description_hi, icon, is_active, sort_order
        )
        SELECT slug, name_ar, name_en, name_hi, description_ar, description_en, description_hi, icon, is_active, sort_order
        FROM seed.categories;
      ''');
      db.execute('''
        UPDATE main.categories
        SET
          name_ar = COALESCE((SELECT sc.name_ar FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), name_ar),
          name_en = COALESCE((SELECT sc.name_en FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), name_en),
          name_hi = COALESCE((SELECT sc.name_hi FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), name_hi),
          description_ar = COALESCE((SELECT sc.description_ar FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), description_ar),
          description_en = COALESCE((SELECT sc.description_en FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), description_en),
          description_hi = COALESCE((SELECT sc.description_hi FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), description_hi),
          icon = COALESCE((SELECT sc.icon FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), icon),
          sort_order = COALESCE((SELECT sc.sort_order FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), sort_order),
          is_active = COALESCE((SELECT sc.is_active FROM seed.categories sc WHERE sc.slug = main.categories.slug LIMIT 1), is_active),
          parent_id = (
            SELECT mp.id
            FROM seed.categories sc
            JOIN seed.categories sp ON sp.id = sc.parent_id
            JOIN main.categories mp ON mp.slug = sp.slug
            WHERE sc.slug = main.categories.slug
            LIMIT 1
          );
      ''');
      db.execute('''
        INSERT INTO main.authors (name_ar, name_en, name_hi, nationality, biography_ar, biography_en, source_reference)
        SELECT sa.name_ar, sa.name_en, sa.name_hi, sa.nationality, sa.biography_ar, sa.biography_en, sa.source_reference
        FROM seed.authors sa
        WHERE NOT EXISTS (
          SELECT 1 FROM main.authors ma WHERE ma.name_en = sa.name_en
        );
      ''');
      db.execute('''
        UPDATE main.authors
        SET
          name_hi = COALESCE(NULLIF(name_hi, ''), (SELECT sa.name_hi FROM seed.authors sa WHERE sa.name_en = main.authors.name_en LIMIT 1)),
          nationality = COALESCE(NULLIF(nationality, ''), (SELECT sa.nationality FROM seed.authors sa WHERE sa.name_en = main.authors.name_en LIMIT 1));
      ''');
      db.execute('''
        INSERT INTO main.sources (source_name, source_name_ar, source_url, bibliographic_reference, license_id)
        SELECT ss.source_name, ss.source_name_ar, ss.source_url, ss.bibliographic_reference,
          (SELECT ml.id FROM main.licenses ml WHERE ml.code = sl.code LIMIT 1)
        FROM seed.sources ss
        JOIN seed.licenses sl ON sl.id = ss.license_id
        WHERE NOT EXISTS (
          SELECT 1 FROM main.sources ms WHERE ms.source_name = ss.source_name
        );
      ''');

      // 2. Insert missing editorial quotes using scalar correlated LIMIT 1 subqueries
      //    (prevents Cartesian multiplication even if main.authors/sources had duplicates).
      db.execute('''
        INSERT INTO main.quotes (
          original_text, original_language, arabic_translation, english_translation, hindi_text,
          translation_status, translator_attribution, author_id, category_id, source_id,
          attribution_status, license_id, original_work_rights, translation_rights,
          license_evidence, origin, search_text_ar, search_text_en, search_text_hi, created_at
        )
        SELECT
          sq.original_text,
          sq.original_language,
          sq.arabic_translation,
          sq.english_translation,
          sq.hindi_text,
          sq.translation_status,
          sq.translator_attribution,
          (SELECT ma.id FROM main.authors ma WHERE ma.name_en = sa.name_en LIMIT 1),
          (SELECT mc.id FROM main.categories mc WHERE mc.slug = sc.slug LIMIT 1),
          CASE WHEN ss.source_name IS NULL THEN NULL
               ELSE (SELECT ms.id FROM main.sources ms WHERE ms.source_name = ss.source_name LIMIT 1) END,
          sq.attribution_status,
          (SELECT ml.id FROM main.licenses ml WHERE ml.code = sl.code LIMIT 1),
          sq.original_work_rights,
          sq.translation_rights,
          sq.license_evidence,
          sq.origin,
          sq.search_text_ar,
          sq.search_text_en,
          sq.search_text_hi,
          sq.created_at
        FROM seed.quotes sq
        JOIN seed.authors sa ON sa.id = sq.author_id
        JOIN seed.categories sc ON sc.id = sq.category_id
        JOIN seed.licenses sl ON sl.id = sq.license_id
        LEFT JOIN seed.sources ss ON ss.id = sq.source_id
        WHERE sq.origin = 'editorial'
          AND NOT EXISTS (
            SELECT 1 FROM main.quotes mq WHERE mq.original_text = sq.original_text
          );
      ''');

      // 3. Rebuild FTS5 cleanly for Hindi and newly merged quotes (no duplicates)
      db.execute('''
        DELETE FROM main.quotes_fts WHERE quote_id IN (
          SELECT id FROM main.quotes WHERE original_language = 'hi' OR length(trim(search_text_hi)) > 0
        );
      ''');
      db.execute('''
        INSERT INTO main.quotes_fts (
          quote_id, search_text_ar, search_text_en,
          author_search_ar, author_search_en,
          category_search_ar, category_search_en
        )
        SELECT
          q.id,
          q.search_text_ar,
          trim(coalesce(q.search_text_en, '') || ' ' || coalesce(q.search_text_hi, '')),
          coalesce(a.name_ar, ''),
          trim(lower(coalesce(a.name_en, '')) || ' ' || coalesce(a.name_hi, '')),
          coalesce(c.name_ar, ''),
          lower(coalesce(c.name_en, ''))
        FROM main.quotes q
        JOIN main.authors a ON a.id = q.author_id
        JOIN main.categories c ON c.id = q.category_id
        WHERE q.original_language = 'hi' OR length(trim(q.search_text_hi)) > 0;
      ''');
      db.execute('''
        INSERT OR IGNORE INTO main.quote_categories (
          quote_id, category_id, confidence, assignment_method, review_status
        )
        SELECT
          (SELECT mq.id FROM main.quotes mq WHERE mq.original_text = sq.original_text LIMIT 1),
          (SELECT mc.id FROM main.categories mc WHERE mc.slug = sc.slug LIMIT 1),
          sqc.confidence,
          sqc.assignment_method,
          sqc.review_status
        FROM seed.quote_categories sqc
        JOIN seed.quotes sq ON sq.id = sqc.quote_id
        JOIN seed.categories sc ON sc.id = sqc.category_id
        WHERE EXISTS (SELECT 1 FROM main.quotes mq WHERE mq.original_text = sq.original_text)
          AND EXISTS (SELECT 1 FROM main.categories mc WHERE mc.slug = sc.slug);
      ''');
      db.execute('COMMIT;');
    } catch (_) {
      try {
        db.execute('ROLLBACK;');
      } catch (_) {}
      rethrow;
    } finally {
      db.execute('DETACH DATABASE seed;');
    }
  } finally {
    db.dispose();
  }
}
