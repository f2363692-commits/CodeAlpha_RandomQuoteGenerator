import 'package:flutter/services.dart';

class PickedLocalFile {
  const PickedLocalFile({required this.name, required this.content});
  final String name;
  final String content;
}

/// Native Android bridge for `ACTION_OPEN_DOCUMENT` file picking and
/// opening external HTTP(S) source URLs without third-party plugins.
class PlatformBridge {
  const PlatformBridge._();

  static const MethodChannel _channel = MethodChannel(
    'com.quotely.quotely/platform_bridge',
  );

  static Future<PickedLocalFile?> pickLocalQuoteFile() async {
    final res = await _channel.invokeMapMethod<String, dynamic>(
      'pickLocalQuoteFile',
    );
    if (res == null) return null;
    final name = (res['name'] as String? ?? 'imported_quotes.json').trim();
    final content = res['content'] as String? ?? '';
    return PickedLocalFile(name: name, content: content);
  }

  static Future<bool> openExternalUrl(String url) async {
    if (!url.startsWith('https://') && !url.startsWith('http://')) {
      return false;
    }
    final opened = await _channel.invokeMethod<bool>('openExternalUrl', {
      'url': url,
    });
    return opened ?? false;
  }

  static Future<bool> canDrawOverlays() async {
    try {
      final res = await _channel.invokeMethod<bool>('canDrawOverlays');
      return res ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> requestOverlayPermission() async {
    await _channel.invokeMethod<bool>('requestOverlayPermission');
  }

  static Future<void> syncLockScreenQuoteSettings({
    required bool enabled,
    required String language,
    required int cooldownMinutes,
    required String contentType,
    int displayDurationSeconds = 10,
  }) async {
    await _channel.invokeMethod<bool>('syncLockScreenQuoteSettings', {
      'enabled': enabled,
      'language': language,
      'cooldownMinutes': cooldownMinutes,
      'contentType': contentType,
      'displayDurationSeconds': displayDurationSeconds,
    });
  }

  static Future<bool> testLockScreenQuoteOverlay() async {
    final sent = await _channel.invokeMethod<bool>(
      'testLockScreenQuoteOverlay',
    );
    return sent ?? false;
  }
}
