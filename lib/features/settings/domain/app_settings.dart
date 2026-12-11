import 'package:flutter/material.dart';

/// Quotation display modes defined in SRS Section 4.
enum QuoteDisplayMode {
  /// Default: display the quotation in the selected application language.
  selectedLanguageOnly,

  /// Display the reviewed translation when available (or native text if already
  /// in the selected language).
  translationOnly,

  /// Display the selected language text together with the original text as a
  /// secondary element whenever the original language differs from the
  /// selected language (never duplicating identical text).
  originalAndTranslation,
}

/// Immutable user preferences for Quotely.
class AppSettings {
  const AppSettings({
    this.languageCode = 'en',
    this.themeMode = ThemeMode.system,
    this.displayMode = QuoteDisplayMode.selectedLanguageOnly,
  });

  final String languageCode;
  final ThemeMode themeMode;
  final QuoteDisplayMode displayMode;

  Locale get locale => Locale(languageCode);
  bool get isArabic => languageCode == 'ar';

  AppSettings copyWith({
    String? languageCode,
    ThemeMode? themeMode,
    QuoteDisplayMode? displayMode,
  }) {
    return AppSettings(
      languageCode: languageCode ?? this.languageCode,
      themeMode: themeMode ?? this.themeMode,
      displayMode: displayMode ?? this.displayMode,
    );
  }
}
