import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';

void main() {
  test(
    'Hierarchical categories compute DISTINCT counts without double-counting multi-label or parent/child quotes',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final licId = await db
          .into(db.licenses)
          .insert(LicensesCompanion.insert(code: 'pd', name: 'Public Domain'));
      final authorId = await db
          .into(db.authors)
          .insert(
            AuthorsCompanion.insert(nameAr: 'ابن خلدون', nameEn: 'Ibn Khaldun'),
          );
      final parentId = await db
          .into(db.categories)
          .insert(
            CategoriesCompanion.insert(
              slug: 'literature',
              nameAr: 'الأدب',
              nameEn: 'Literature',
              nameHi: const Value('साहित्य'),
              descriptionEn: const Value('Literary prose'),
              icon: 'menu_book',
              sortOrder: const Value(1),
            ),
          );
      final childId = await db
          .into(db.categories)
          .insert(
            CategoriesCompanion.insert(
              slug: 'history',
              nameAr: 'التاريخ',
              nameEn: 'History',
              nameHi: const Value('इतिहास'),
              parentId: Value(parentId),
              icon: 'history_edu',
              sortOrder: const Value(2),
            ),
          );

      final q1 = await db
          .into(db.quotes)
          .insert(
            QuotesCompanion.insert(
              originalText: 'History is a mirror of civilizations.',
              originalLanguage: 'en',
              authorId: authorId,
              categoryId: childId,
              licenseId: licId,
            ),
          );

      // Link q1 to BOTH parent and child in quote_categories
      await db
          .into(db.quoteCategories)
          .insert(
            QuoteCategoriesCompanion.insert(
              quoteId: q1,
              categoryId: childId,
              confidence: const Value(0.95),
              assignmentMethod: const Value('author_work_context'),
              reviewStatus: const Value('approved'),
            ),
          );
      await db
          .into(db.quoteCategories)
          .insert(
            QuoteCategoriesCompanion.insert(
              quoteId: q1,
              categoryId: parentId,
              confidence: const Value(0.88),
              assignmentMethod: const Value('semantic_rules'),
              reviewStatus: const Value('approved'),
            ),
          );

      final counts = await db.getCategoriesWithCounts('en');
      final parentEntry = counts.firstWhere(
        (c) => c.category.slug == 'literature',
      );
      final childEntry = counts.firstWhere((c) => c.category.slug == 'history');

      // Must count q1 ONCE for parent (not 2x or 3x) and ONCE for child!
      expect(parentEntry.quoteCount, 1);
      expect(childEntry.quoteCount, 1);
      expect(parentEntry.category.nameHi, 'साहित्य');
      expect(childEntry.category.parentId, parentId);

      // getQuotesByCategory on parent returns q1 exactly once
      final parentQuotes = await db.getQuotesByCategory(
        parentId,
        languageCode: 'en',
      );
      expect(parentQuotes, hasLength(1));
    },
  );

  test(
    'Pre-populated quotely_seed.db v4 opens with 19 multilingual categories and zero empty categories',
    () async {
      final seedFile = File('assets/db/quotely_seed.db');
      expect(seedFile.existsSync(), isTrue);

      final tmp = await Directory.systemTemp.createTemp('quotely_cat_seed_');
      addTearDown(() => tmp.delete(recursive: true));
      final copyPath = '${tmp.path}${Platform.pathSeparator}seed.db';
      await seedFile.copy(copyPath);

      final db = AppDatabase(NativeDatabase(File(copyPath)));
      addTearDown(db.close);

      final enCats = await db.getCategoriesWithCounts('en');
      final arCats = await db.getCategoriesWithCounts('ar');
      final hiCats = await db.getCategoriesWithCounts('hi');

      expect(enCats.length, 19);
      expect(arCats.length, 19);
      expect(hiCats.length, 19);

      for (final c in enCats) {
        expect(
          c.quoteCount,
          greaterThan(0),
          reason: 'Category ${c.category.slug} must not be empty',
        );
        expect(c.category.nameHi, isNotNull);
        expect(c.category.descriptionEn, isNotNull);
      }

      final parents = enCats.where((c) => c.category.parentId == null).length;
      final subs = enCats.where((c) => c.category.parentId != null).length;
      expect(parents, 7);
      expect(subs, 12);
    },
  );
}
