import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/features/settings/data/settings_repository.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('SettingsRepository & AppSettingsNotifier Persistence', () {
    test(
      'loads safe defaults and persists language, themeMode, and displayMode across restart',
      () async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final repo = SettingsRepository(prefs);

        final notifier1 = AppSettingsNotifier(repo);
        expect(notifier1.state.languageCode, 'en');
        expect(notifier1.state.themeMode, ThemeMode.system);
        expect(
          notifier1.state.displayMode,
          QuoteDisplayMode.selectedLanguageOnly,
        );

        await notifier1.setLanguage('ar');
        await notifier1.setThemeMode(ThemeMode.dark);
        await notifier1.setDisplayMode(QuoteDisplayMode.originalAndTranslation);

        // Invalid language code must be ignored
        await notifier1.setLanguage('fr');
        expect(notifier1.state.languageCode, 'ar');

        // Simulate restart with fresh repository + notifier reading same prefs
        final notifier2 = AppSettingsNotifier(SettingsRepository(prefs));
        expect(notifier2.state.languageCode, 'ar');
        expect(notifier2.state.isArabic, isTrue);
        expect(notifier2.state.themeMode, ThemeMode.dark);
        expect(
          notifier2.state.displayMode,
          QuoteDisplayMode.originalAndTranslation,
        );
      },
    );

    test('toggleLanguage and toggleLightDark switch cleanly', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final notifier = AppSettingsNotifier(SettingsRepository(prefs));

      await notifier.toggleLanguage();
      expect(notifier.state.languageCode, 'ar');
      await notifier.toggleLanguage();
      expect(notifier.state.languageCode, 'en');

      await notifier.toggleLightDark(Brightness.light);
      expect(notifier.state.themeMode, ThemeMode.dark);
      await notifier.toggleLightDark(Brightness.dark);
      expect(notifier.state.themeMode, ThemeMode.light);
    });
  });
}
