import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  group('QuoteShareService — Error & Cancellation Handling', () {
    test('returns success when native share completes', () async {
      final svc = QuoteShareService(
        shareFn: (_) async =>
            const ShareResult('com.example', ShareResultStatus.success),
      );
      expect(await svc.shareTextWithResult('Test'), ShareResultStatus.success);
    });

    test('returns dismissed cleanly when user cancels share sheet', () async {
      final svc = QuoteShareService(
        shareFn: (_) async =>
            const ShareResult('', ShareResultStatus.dismissed),
      );
      expect(
        await svc.shareTextWithResult('Test'),
        ShareResultStatus.dismissed,
      );
    });

    test(
      'catches platform exceptions and returns unavailable safely',
      () async {
        final svc = QuoteShareService(
          shareFn: (_) async => throw Exception('Share sheet failed'),
        );
        expect(
          await svc.shareTextWithResult('Test'),
          ShareResultStatus.unavailable,
        );
        await svc.shareText('Test');
      },
    );
  });

  test(
    'ResolvedQuoteDisplay.formatForSharing isolates Arabic RTL & English LTR',
    () {
      const display = ResolvedQuoteDisplay(
        quoteId: 1,
        primaryText: 'الصبر مفتاح الفرج',
        primaryLanguage: 'ar',
        secondaryText: 'Patience is the key to relief',
        secondaryLanguage: 'en',
        authorName: 'حكمة عربية',
        categoryName: 'الصبر',
        attributionStatus: 'verified',
        sourceName: 'مصدر موثق',
      );
      final formatted = display.formatForSharing();
      expect(formatted, contains('\u2067«الصبر مفتاح الفرج»\u2069'));
      expect(
        formatted,
        contains('\u2066“Patience is the key to relief”\u2069'),
      );
      expect(formatted, contains('— حكمة عربية (مصدر موثق)'));
    },
  );
}
