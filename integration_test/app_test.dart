import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:quotely/app/app.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Quotely end-to-end offline user journey across all 5 tabs', (
    WidgetTester tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const QuotelyApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 2));

    // 1. Home screen renders Daily Quote & New Quote
    expect(find.byKey(const Key('new_quote_button')), findsOneWidget);
    await tester.tap(find.byKey(const Key('new_quote_button')));
    await tester.pumpAndSettle();

    // 2. Favorite current quote
    final favBtn = find.byKey(const Key('favorite_quote_button'));
    await tester.ensureVisible(favBtn);
    await tester.pumpAndSettle();
    await tester.tap(favBtn);
    await tester.pumpAndSettle();

    // 3. Open Quote Image Studio & switch template
    final imgBtn = find.byKey(const Key('create_quote_image_button'));
    await tester.ensureVisible(imgBtn);
    await tester.pumpAndSettle();
    await tester.tap(imgBtn);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('template_obsidian_gold')), findsOneWidget);
    await tester.tap(find.byKey(const Key('template_obsidian_gold')));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 4. Open Settings & return
    await tester.tap(find.byKey(const Key('open_settings_button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('daily_notification_switch')), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 5. Switch to Discover, Search, Favorites, and Library tabs
    for (final tabIndex in [1, 2, 3, 4]) {
      final navBar = find.byType(NavigationBar);
      final dests = find.descendant(
        of: navBar,
        matching: find.byType(NavigationDestination),
      );
      await tester.tap(dests.at(tabIndex));
      await tester.pumpAndSettle();
    }
  });
}
