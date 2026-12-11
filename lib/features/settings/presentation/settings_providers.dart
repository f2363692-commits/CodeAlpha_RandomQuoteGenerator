import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/features/settings/data/settings_repository.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in `main.dart` with the initialized SharedPreferences instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden at app startup.',
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

class AppSettingsNotifier extends StateNotifier<AppSettings> {
  AppSettingsNotifier(this._repository) : super(_repository.load());

  final SettingsRepository _repository;

  Future<void> setLanguage(String languageCode) async {
    if (languageCode != 'ar' && languageCode != 'en') return;
    if (state.languageCode == languageCode) return;
    state = state.copyWith(languageCode: languageCode);
    await _repository.saveLanguage(languageCode);
  }

  Future<void> toggleLanguage() async {
    await setLanguage(state.isArabic ? 'en' : 'ar');
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (state.themeMode == mode) return;
    state = state.copyWith(themeMode: mode);
    await _repository.saveThemeMode(mode);
  }

  Future<void> toggleLightDark(Brightness currentPlatformBrightness) async {
    final currentlyDark =
        state.themeMode == ThemeMode.dark ||
        (state.themeMode == ThemeMode.system &&
            currentPlatformBrightness == Brightness.dark);
    await setThemeMode(currentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  Future<void> setDisplayMode(QuoteDisplayMode mode) async {
    if (state.displayMode == mode) return;
    state = state.copyWith(displayMode: mode);
    await _repository.saveDisplayMode(mode);
  }
}

final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettings>((ref) {
      return AppSettingsNotifier(ref.watch(settingsRepositoryProvider));
    });
