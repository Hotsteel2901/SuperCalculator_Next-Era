import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as prism;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supercalculator_next_era/app/theme/prism_host.dart';
import 'package:supercalculator_next_era/features/data_analysis/data_analysis_page.dart';
import 'package:supercalculator_next_era/features/statistics/statistics_page.dart';
import 'package:supercalculator_next_era/l10n/generated/app_localizations.dart';
import 'package:supercalculator_next_era/l10n/localization.dart';

import 'support/workbench.dart';

Future<void> mount(WidgetTester tester, Widget tool) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(430, 840);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => PrismHost(child: child!),
        home: Scaffold(body: tool),
      ),
    ),
  );
  await frames(tester);
}

Future<void> settleBackend(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 220)),
  );
  await frames(tester);
}

void main() {
  testWidgets('fitting model switches inputs and reports invalid pasted rows', (
    tester,
  ) async {
    await mount(tester, const DataAnalysisPage());
    final inputs = find.byType(EditableText);
    expect(inputs, findsNWidgets(2));
    await openControl(
      tester,
      find.textContaining(RegExp(r'^linear$', caseSensitive: false)).first,
    );
    await openControl(
      tester,
      find.textContaining(RegExp(r'^polynomial$', caseSensitive: false)).last,
    );
    expect(inputs, findsNWidgets(3));
    await tester.enterText(inputs.first, 'x,y\n0,1\n1,4\n2,9\n3,16');
    await openControl(tester, find.text('Fit'));
    await settleBackend(tester);
    expect(find.textContaining('RMSE ='), findsOneWidget);
    expect(find.text('Residuals (observed − fitted)'), findsOneWidget);
    await tester.enterText(inputs.first, 'x,y\n0,1\n1,4\n2,');
    await openControl(tester, find.text('Fit'));
    expect(find.textContaining('Line 4:'), findsOneWidget);
    expect(find.textContaining('RMSE ='), findsNothing);
  });

  testWidgets(
    'statistics switches among actual charts and displays the gallery',
    (tester) async {
      await mount(tester, const StatisticsPage());
      await openControl(tester, find.text('Calculate statistics'));
      await settleBackend(tester);
      expect(find.text('Distribution gallery'), findsOneWidget);
      await openControl(tester, find.text('Count histogram').first);
      await openControl(tester, find.text('Pie chart').last);
      expect(find.text('Pie chart'), findsWidgets);
      expect(find.text('Density histogram'), findsNothing);
      await openControl(tester, find.text('Pie chart').first);
      await openControl(tester, find.text('Show all charts').last);
      expect(find.text('Count histogram'), findsOneWidget);
      expect(find.text('Density histogram'), findsOneWidget);
      expect(find.text('Cumulative frequency'), findsOneWidget);
      expect(find.byType(prism.FilledButton), findsOneWidget);
    },
  );
}
