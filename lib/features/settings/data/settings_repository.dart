import 'package:flutter/material.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists language, theme mode, and quote display mode locally.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String _keyLanguage = 'quotely_language_code';
  static const String _keyThemeMode = 'quotely_theme_mode';
  static const String _keyDisplayMode = 'quotely_display_mode';

  AppSettings load() {
    final lang = _prefs.getString(_keyLanguage);
    final safeLang = (lang == 'ar' || lang == 'en') ? lang! : 'en';

    final themeName = _prefs.getString(_keyThemeMode);
    final themeMode = switch (themeName) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    final displayName = _prefs.getString(_keyDisplayMode);
    final displayMode = switch (displayName) {
      'translationOnly' => QuoteDisplayMode.translationOnly,
      'originalAndTranslation' => QuoteDisplayMode.originalAndTranslation,
      _ => QuoteDisplayMode.selectedLanguageOnly,
    };

    return AppSettings(
      languageCode: safeLang,
      themeMode: themeMode,
      displayMode: displayMode,
    );
  }

  Future<void> saveLanguage(String languageCode) async {
    if (languageCode != 'ar' && languageCode != 'en') return;
    await _prefs.setString(_keyLanguage, languageCode);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(_keyThemeMode, value);
  }

  Future<void> saveDisplayMode(QuoteDisplayMode mode) async {
    await _prefs.setString(_keyDisplayMode, mode.name);
  }
}
