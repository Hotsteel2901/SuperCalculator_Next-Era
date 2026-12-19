import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supercalculator_next_era/core/plot/interactive_plot_view.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';
import 'package:supercalculator_next_era/core/ui/prism_field.dart';
import 'package:supercalculator_next_era/features/plotting/mixed_plot_panel.dart';
import 'package:supercalculator_next_era/features/plotting/plot_page.dart';

import 'support/workbench.dart';

void main() {
  testWidgets(
    'window resize and mixed switches preserve independent workspaces',
    (tester) async {
      await bootWorkbench(
        tester,
        size: const Size(1100, 780),
        settings: const AppSettings(
          locale: AppLocale.english,
          startPage: StartPage.plotting,
        ),
      );
      Finder activeField() => find
          .descendant(
            of: find.byType(PlotPage),
            matching: find.byType(EditableText),
          )
          .first;
      expect(
        tester.widget<EditableText>(activeField()).controller.text,
        'sin(x)',
      );
      await tester.enterText(activeField(), 'x^3+1');
      await openControl(tester, find.text('Parametric'));
      expect(
        tester.widget<EditableText>(activeField()).controller.text,
        'cos(t)',
      );
      await tester.enterText(activeField(), '2*cos(t)');
      await openControl(tester, find.text('Mixed plot'));
      expect(find.byType(MixedPlotPanel), findsOneWidget);
      expect(find.byType(InteractivePlotView), findsOneWidget);
      final field = find
          .descendant(
            of: find.byType(MixedPlotPanel),
            matching: find.byType(EditableText),
          )
          .first;
      await reveal(tester, field);
      await tester.enterText(field, '(3, 4)');
      await tester.pump(const Duration(milliseconds: 500));
      expect(
        tester
            .widget<InteractivePlotView>(find.byType(InteractivePlotView))
            .markedPoints
            .single
            .x,
        3,
      );
      await openControl(tester, find.text('y = f(x)'));
      expect(
        tester.widget<EditableText>(activeField()).controller.text,
        'x^3+1',
      );
      await openControl(tester, find.text('Parametric'));
      expect(
        tester.widget<EditableText>(activeField()).controller.text,
        '2*cos(t)',
      );
      await openControl(tester, find.text('Mixed plot'));
      expect(tester.widget<EditableText>(field).controller.text, '(3, 4)');
      tester.view.physicalSize = const Size(360, 640);
      await frames(tester);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Prism fields show a screen-reader-visible validation error', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkbenchField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'X',
              errorText: 'Enter a finite X',
            ),
          ),
        ),
      ),
    );
    expect(find.text('Enter a finite X'), findsOneWidget);
  });
}
