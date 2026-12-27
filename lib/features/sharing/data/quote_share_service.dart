import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Encapsulates native copy and share actions with safe cancellation and error
/// handling so platform share-sheet errors never crash the UI.
class QuoteShareService {
  const QuoteShareService({
    Future<ShareResult> Function(ShareParams params)? shareFn,
  }) : _shareFn = shareFn;

  final Future<ShareResult> Function(ShareParams params)? _shareFn;

  Future<void> copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  /// Opens the native share sheet safely, catching platform errors without
  /// crashing the UI.
  Future<void> shareText(String text, {String? subject}) async {
    await shareTextWithResult(text, subject: subject);
  }

  /// Opens the native share sheet and returns [ShareResultStatus]:
  /// - `success`: user completed sharing
  /// - `dismissed`: user cancelled / dismissed the sheet (harmless)
  /// - `unavailable`: platform share sheet failed or is unavailable
  Future<ShareResultStatus> shareTextWithResult(
    String text, {
    String? subject,
  }) async {
    try {
      final params = ShareParams(text: text, subject: subject);
      final result = await (_shareFn != null
          ? _shareFn(params)
          : SharePlus.instance.share(params));
      return result.status;
    } catch (_) {
      return ShareResultStatus.unavailable;
    }
  }
}

final quoteShareServiceProvider = Provider<QuoteShareService>((ref) {
  return const QuoteShareService();
});
