import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:quotely/app/app.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Quotely end-to-end offline user journey on real Android device',
    (WidgetTester tester) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: const QuotelyApp(),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // 1. Home screen renders Daily Quote & New Quote
      final newQuoteBtn = find.byKey(const Key('new_quote_button'));
      expect(newQuoteBtn, findsOneWidget);
      await tester.ensureVisible(newQuoteBtn);
      await tester.pumpAndSettle();
      await tester.tap(newQuoteBtn);
      await tester.pumpAndSettle();

      // 2. Favorite current quote
      final favBtn = find.byKey(const Key('favorite_quote_button'));
      await tester.ensureVisible(favBtn);
      await tester.pumpAndSettle();
      await tester.tap(favBtn);
      await tester.pumpAndSettle();

      // Wait for floating SnackBar to dismiss before tapping Image button
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      // 3. Open Quote Image Studio, switch template, and save PNG locally
      final imgBtn = find.byKey(const Key('create_quote_image_button'));
      await tester.ensureVisible(imgBtn);
      await tester.pumpAndSettle();
      await tester.tap(imgBtn);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('template_obsidian_gold')), findsOneWidget);
      await tester.tap(find.byKey(const Key('template_obsidian_gold')));
      await tester.pumpAndSettle();

      final saveImgBtn = find.byKey(const Key('save_quote_image_button'));
      await tester.ensureVisible(saveImgBtn);
      await tester.pumpAndSettle();
      await tester.tap(saveImgBtn);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Scroll back to top of HomeScreen so header buttons are visible
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 600));
      await tester.pumpAndSettle();

      // 4. Open Settings, inspect notification switch & About/Privacy, return
      await tester.tap(find.byKey(const Key('open_settings_button')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('daily_notification_switch')),
        findsOneWidget,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();

      // 5. Switch to Arabic RTL and back to English LTR
      await tester.tap(find.byKey(const Key('language_toggle_button')));
      await tester.pumpAndSettle();
      expect(
        Directionality.of(
          tester.element(find.byKey(const Key('language_toggle_button'))),
        ),
        TextDirection.rtl,
      );
      await tester.tap(find.byKey(const Key('language_toggle_button')));
      await tester.pumpAndSettle();
      expect(
        Directionality.of(
          tester.element(find.byKey(const Key('language_toggle_button'))),
        ),
        TextDirection.ltr,
      );

      // 6. Navigate through Discover, Search, Favorites, and Library tabs
      final navBar = find.byType(NavigationBar);
      final dests = find.descendant(
        of: navBar,
        matching: find.byType(NavigationDestination),
      );

      // Discover -> open Wisdom category -> back
      await tester.tap(dests.at(1));
      await tester.pumpAndSettle();
      final wisdomCard = find.byKey(const Key('category_card_wisdom'));
      await tester.ensureVisible(wisdomCard);
      await tester.pumpAndSettle();
      await tester.tap(wisdomCard);
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Search -> Arabic & English FTS5 query
      await tester.tap(dests.at(2));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('search_input_field')),
        'الصبر',
      );
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('search_input_field')),
        'imagination',
      );
      await tester.pumpAndSettle();

      // Favorites tab (should show saved quote)
      await tester.tap(dests.at(3));
      await tester.pumpAndSettle();
      expect(find.text('No saved quotations yet'), findsNothing);

      // Library tab -> Add personal quote -> Switch to History
      await tester.tap(dests.at(4));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab_add_user_quote')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('user_quote_text_field')),
        'Real device integration test quote.',
      );
      await tester.tap(find.byKey(const Key('user_quote_save_button')));
      await tester.pumpAndSettle();
      expect(find.text('Real device integration test quote.'), findsOneWidget);

      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('clear_history_button')), findsOneWidget);
    },
  );
}
