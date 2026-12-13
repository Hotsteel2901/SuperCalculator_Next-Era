import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/ui/dial.dart';

void main() {
  testWidgets(
    'Every Dial path paints a visible, distinct silhouette in Prism at 20 dp',
    (tester) async {
      final key = GlobalKey();
      expect(Dial.catalogue.length, 144);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 288,
                height: 288,
                child: Wrap(
                  children: [
                    for (final glyph in Dial.catalogue.values)
                      SizedBox.square(
                        dimension: 24,
                        child: Center(
                          child: DialIcon(glyph, size: 20, color: Colors.white),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final silhouettes = <String, String>{};
      await tester.runAsync(() async {
        final img = await boundary.toImage();
        final data = (await img.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        for (final (i, name) in Dial.catalogue.keys.indexed) {
          var ink = 0;
          final pattern = StringBuffer();
          for (var y = 0; y < 24; y++) {
            for (var x = 0; x < 24; x++) {
              final alpha = data.getUint8(
                ((i ~/ 12 * 24 + y) * img.width + i % 12 * 24 + x) * 4 + 3,
              );
              if (alpha >= 120) ink++;
              pattern.writeCharCode(alpha);
            }
          }
          expect(ink, greaterThan(10), reason: 'blank glyph: $name');
          expect(ink, lessThan(300), reason: 'solid or clipped: $name');
          expect(
            silhouettes[pattern.toString()],
            isNull,
            reason: 'duplicate: $name',
          );
          silhouettes[pattern.toString()] = name;
        }
        img.dispose();
      });
      expect(silhouettes.length, Dial.catalogue.length);
    },
  );
}
