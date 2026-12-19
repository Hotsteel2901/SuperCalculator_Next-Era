import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supercalculator_next_era/core/plot/interactive_plot_view.dart';
import 'package:supercalculator_next_era/core/plot/plot_point.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';

void main() {
  test('liquid glass dock defaults to off and persists independently', () {
    expect(AppSettings.fromJson({}).liquidGlassDock, false);
    final value = AppSettings.defaults.copyWith(liquidGlassDock: true);
    expect(AppSettings.fromJson(value.toJson()).liquidGlassDock, true);
    expect(value.copyWith(highContrast: true).liquidGlassDock, true);
  });

  testWidgets(
    'inline chart wheel scrolls the tool; Ctrl wheel zooms the chart',
    (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      final key = GlobalKey<InteractivePlotViewState>();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: Column(
                children: [
                  SizedBox(
                    width: 500,
                    height: 250,
                    child: InteractivePlotView(
                      key: key,
                      points: const [PlotPoint(-2, -2), PlotPoint(2, 2)],
                      mode: 'function',
                      scheme: ThemeData().colorScheme,
                      scrollZoom: false,
                      animateDraw: false,
                    ),
                  ),
                  const SizedBox(height: 1000),
                ],
              ),
            ),
          ),
        ),
      );
      final original = key.currentState!.viewport;
      Future<void> wheel(double dy) async {
        await tester.sendEventToBinding(
          PointerScrollEvent(
            kind: PointerDeviceKind.mouse,
            position: tester.getCenter(find.byType(InteractivePlotView)),
            scrollDelta: Offset(0, dy),
          ),
        );
        await tester.pumpAndSettle();
      }

      await wheel(85);
      expect(controller.offset, greaterThan(0));
      expect(key.currentState!.viewport, original);
      controller.jumpTo(0);
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await wheel(-85);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(controller.offset, 0);
      expect(key.currentState!.viewport.xSpan, lessThan(original.xSpan));
      await tester.pump(const Duration(milliseconds: 200));
    },
  );
}
