import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/platform/platform_bridge.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LockScreenQuoteSettings {
  const LockScreenQuoteSettings({
    this.enabled = false,
    this.language = 'app',
    this.cooldownMinutes = 0,
    this.contentType = 'all',
    this.displayDurationSeconds = 10,
  });

  final bool enabled;
  final String language; // 'app' | 'ar' | 'en' | 'hi'
  final int cooldownMinutes; // 0 | 1 | 5 | 15 | 30 | 60 | 180
  final String contentType; // 'all' | 'verified_only' | 'editorial_only'
  final int displayDurationSeconds; // 5 | 10 | 15 | 0 (manual)

  LockScreenQuoteSettings copyWith({
    bool? enabled,
    String? language,
    int? cooldownMinutes,
    String? contentType,
    int? displayDurationSeconds,
  }) {
    return LockScreenQuoteSettings(
      enabled: enabled ?? this.enabled,
      language: language ?? this.language,
      cooldownMinutes: cooldownMinutes ?? this.cooldownMinutes,
      contentType: contentType ?? this.contentType,
      displayDurationSeconds:
          displayDurationSeconds ?? this.displayDurationSeconds,
    );
  }
}

class LockScreenQuoteNotifier extends StateNotifier<LockScreenQuoteSettings> {
  LockScreenQuoteNotifier({
    required SharedPreferences prefs,
    required String appLanguage,
  }) : _prefs = prefs,
       _appLanguage = appLanguage,
       super(_load(prefs)) {
    _syncNative();
  }

  final SharedPreferences _prefs;
  final String _appLanguage;

  static const _kEnabled = 'quotely.lock_screen.enabled';
  static const _kLang = 'quotely.lock_screen.language';
  static const _kCooldown = 'quotely.lock_screen.cooldown_min';
  static const _kContentType = 'quotely.lock_screen.content_type';
  static const _kDuration = 'quotely.lock_screen.duration_sec';

  static LockScreenQuoteSettings _load(SharedPreferences prefs) {
    return LockScreenQuoteSettings(
      enabled: prefs.getBool(_kEnabled) ?? false,
      language: prefs.getString(_kLang) ?? 'app',
      cooldownMinutes: prefs.getInt(_kCooldown) ?? 0,
      contentType: prefs.getString(_kContentType) ?? 'all',
      displayDurationSeconds: prefs.getInt(_kDuration) ?? 10,
    );
  }

  Future<bool> canDrawOverlays() => PlatformBridge.canDrawOverlays();

  Future<void> requestOverlayPermission() =>
      PlatformBridge.requestOverlayPermission();

  /// Enables or disables the centered Lock Screen Overlay card.
  /// If enabling and `SYSTEM_ALERT_WINDOW` is not granted, returns `false`
  /// (unless `skipOverlayPermissionCheck` is true in unit tests).
  Future<bool> setEnabled(
    bool value, {
    bool skipOverlayPermissionCheck = false,
  }) async {
    if (value && !skipOverlayPermissionCheck) {
      final allowed = await PlatformBridge.canDrawOverlays();
      if (!allowed) {
        await _prefs.setBool(_kEnabled, false);
        state = state.copyWith(enabled: false);
        await _syncNative();
        return false;
      }
    }
    await _prefs.setBool(_kEnabled, value);
    state = state.copyWith(enabled: value);
    await _syncNative();
    return true;
  }

  Future<void> setLanguage(String value) async {
    await _prefs.setString(_kLang, value);
    state = state.copyWith(language: value);
    await _syncNative();
  }

  Future<void> setCooldownMinutes(int minutes) async {
    await _prefs.setInt(_kCooldown, minutes);
    state = state.copyWith(cooldownMinutes: minutes);
    await _syncNative();
  }

  Future<void> setContentType(String contentType) async {
    await _prefs.setString(_kContentType, contentType);
    state = state.copyWith(contentType: contentType);
    await _syncNative();
  }

  Future<void> setDisplayDurationSeconds(int seconds) async {
    await _prefs.setInt(_kDuration, seconds);
    state = state.copyWith(displayDurationSeconds: seconds);
    await _syncNative();
  }

  Future<bool> sendTestOverlay() async {
    await _syncNative();
    return PlatformBridge.testLockScreenQuoteOverlay();
  }

  Future<void> _syncNative() async {
    final resolvedLang = state.language == 'app'
        ? _appLanguage
        : state.language;
    try {
      await PlatformBridge.syncLockScreenQuoteSettings(
        enabled: state.enabled,
        language: resolvedLang,
        cooldownMinutes: state.cooldownMinutes,
        contentType: state.contentType,
        displayDurationSeconds: state.displayDurationSeconds,
      );
    } catch (_) {
      // Safe no-op in unit tests / non-Android platforms.
    }
  }
}

final lockScreenQuoteProvider =
    StateNotifierProvider<LockScreenQuoteNotifier, LockScreenQuoteSettings>((
      ref,
    ) {
      final prefs = ref.watch(sharedPreferencesProvider);
      final appLang = ref.watch(appSettingsProvider).languageCode;
      return LockScreenQuoteNotifier(prefs: prefs, appLanguage: appLang);
    });
