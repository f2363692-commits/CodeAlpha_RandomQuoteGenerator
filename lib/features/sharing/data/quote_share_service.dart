import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Encapsulates native copy and share actions for clean testability.
class QuoteShareService {
  const QuoteShareService();

  Future<void> copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  Future<void> shareText(String text, {String? subject}) async {
    await SharePlus.instance.share(ShareParams(text: text, subject: subject));
  }
}

final quoteShareServiceProvider = Provider<QuoteShareService>((ref) {
  return const QuoteShareService();
});
