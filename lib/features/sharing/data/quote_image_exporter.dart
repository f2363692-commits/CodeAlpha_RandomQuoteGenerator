import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Captures a [RepaintBoundary] to high-resolution PNG bytes, saves it
/// locally in app storage, and shares it natively via Android Share Sheet.
class QuoteImageExporter {
  const QuoteImageExporter();

  /// Renders the widget under [boundaryKey] into PNG bytes at [pixelRatio].
  Future<Uint8List> capturePngBytes(
    GlobalKey boundaryKey, {
    double pixelRatio = 3.0,
  }) async {
    final context = boundaryKey.currentContext;
    if (context == null) {
      throw StateError('Quote image preview is not mounted.');
    }
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) {
      throw StateError('Target render object is not a RenderRepaintBoundary.');
    }
    final ui.Image image = await renderObject.toImage(pixelRatio: pixelRatio);
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        throw StateError('Failed to encode quotation image as PNG.');
      }
      return byteData.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  /// Saves PNG bytes into `<appDocumentsDir>/quotely_exports/` offline.
  Future<File> savePngLocally(
    Uint8List pngBytes, {
    required int quoteId,
  }) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final exportDir = Directory(p.join(docsDir.path, 'quotely_exports'));
    await exportDir.create(recursive: true);

    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File(p.join(exportDir.path, 'quotely_${quoteId}_$stamp.png'));
    await file.writeAsBytes(pngBytes, flush: true);
    return file;
  }

  /// Shares a saved PNG file natively using `share_plus`, catching platform
  /// errors cleanly without crashing on user cancellation.
  Future<void> shareImageFile(
    File imageFile, {
    String? caption,
    String? subject,
  }) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(imageFile.path, mimeType: 'image/png')],
          text: caption,
          subject: subject,
        ),
      );
    } catch (_) {
      // Harmless fallback if share sheet is unavailable on platform.
    }
  }
}

final quoteImageExporterProvider = Provider<QuoteImageExporter>((ref) {
  return const QuoteImageExporter();
});
