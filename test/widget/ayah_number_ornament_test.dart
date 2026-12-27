import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';

void main() {
  for (final isArabic in [false, true]) {
    testWidgets('ayah number brackets enclose the number (arabic: $isArabic)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Center(
              child: AyahNumberOrnament(ayahNumber: 6, isArabic: isArabic),
            ),
          ),
        ),
      );
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byType(RichText),
      );
      double left(int i) => paragraph
          .getBoxesForSelection(
            TextSelection(baseOffset: i, extentOffset: i + 1),
          )
          .single
          .left;

      // U+FD3F (opening, curves right) sits right of the number and U+FD3E
      // (closing, curves left) sits left of it, in both app languages.
      expect(left(0), greaterThan(left(1)));
      expect(left(1), greaterThan(left(2)));
    });
  }
}
