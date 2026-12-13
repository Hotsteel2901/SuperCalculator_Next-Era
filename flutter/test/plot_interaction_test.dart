import 'package:supercalculator_next_era/l10n/generated/app_localizations.dart';
import 'package:supercalculator_next_era/core/ui/dial.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:supercalculator_next_era/app/theme/app_theme.dart';
import 'package:supercalculator_next_era/core/plot/interactive_plot_view.dart';
import 'package:supercalculator_next_era/core/plot/plot_point.dart';
import 'package:supercalculator_next_era/core/plot/plot_viewport.dart';
import 'package:supercalculator_next_era/core/ui/feature_widgets.dart';
import 'package:supercalculator_next_era/features/plotting/plot_fullscreen_page.dart';

void main() {
  testWidgets('interactive plot clips its painter to its bounds', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              height: 200,
              width: 300,
              child: InteractivePlotView(
                points: const <PlotPoint>[PlotPoint(0, 0), PlotPoint(1, 1)],
                mode: 'function',
                scheme: ThemeData().colorScheme,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ),
    );

    final view = find.byType(InteractivePlotView);
    expect(view, findsOneWidget);
    expect(
      find.descendant(of: view, matching: find.byType(ClipRRect)),
      findsOneWidget,
    );
  });

  testWidgets('dragging pans the complete data-space coordinate viewport', (
    tester,
  ) async {
    final key = GlobalKey<InteractivePlotViewState>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              height: 200,
              width: 300,
              child: InteractivePlotView(
                key: key,
                points: const <PlotPoint>[
                  PlotPoint(-10, 0),
                  PlotPoint(0, 1),
                  PlotPoint(10, 0),
                ],
                mode: 'function',
                scheme: ThemeData().colorScheme,
              ),
            ),
          ),
        ),
      ),
    );

    final before = key.currentState!.viewport;
    await tester.drag(find.byType(InteractivePlotView), const Offset(60, 30));
    await tester.pumpAndSettle();

    final after = key.currentState!.viewport;
    expect(after.xMin, lessThan(before.xMin));
    expect(after.xMax, lessThan(before.xMax));
    expect(after.yMin, greaterThan(before.yMin));
    expect(after.yMax, greaterThan(before.yMax));
    expect(after.xSpan, closeTo(before.xSpan, 1e-9));
    expect(after.ySpan, closeTo(before.ySpan, 1e-9));
  });

  testWidgets('plot markers use the current axis range for coordinates', (
    tester,
  ) async {
    final key = GlobalKey<InteractivePlotViewState>();
    final marked = <PlotPoint>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              height: 200,
              width: 300,
              child: InteractivePlotView(
                key: key,
                points: const <PlotPoint>[PlotPoint(0, 0)],
                mode: 'function',
                scheme: ThemeData().colorScheme,
                onMarkPoint: marked.add,
              ),
            ),
          ),
        ),
      ),
    );

    final bounds = tester.getTopLeft(find.byType(InteractivePlotView));
    final plotArea = PlotLayout.plotRectFor(const Size(300, 200));
    await tester.tapAt(bounds + plotArea.center);
    // The single-tap callback resolves after the double-tap recognizer's
    // timeout, because the plot also supports double-tap zoom.
    await tester.pump(const Duration(milliseconds: 500));

    expect(marked, hasLength(1));
    expect(marked.single.x, closeTo(0, 1e-6));
    expect(marked.single.y, closeTo(0, 1e-6));
    expect(key.currentState!.viewport, PlotViewport.initial);
  });

  testWidgets('aspect lock keeps circles round on a wide canvas', (
    tester,
  ) async {
    final key = GlobalKey<InteractivePlotViewState>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 200,
            width: 500,
            child: InteractivePlotView(
              key: key,
              points: const <PlotPoint>[
                PlotPoint(1, 0),
                PlotPoint(0, 1),
                PlotPoint(-1, 0),
                PlotPoint(0, -1),
              ],
              mode: 'parametric',
              scheme: ThemeData().colorScheme,
              lockAspect: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final viewport = key.currentState!.viewport;
    final plotRect = PlotLayout.plotRectFor(const Size(500, 200));
    final expected = viewport.xSpan * plotRect.height / plotRect.width;
    expect(viewport.ySpan, closeTo(expected, expected * 0.02));
  });

  testWidgets('expandable chart opens a full-screen secondary page', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ExpandableChart(
            title: 'Spectrum',
            semanticsLabel: 'Spectrum preview',
            painter: LineSeriesPainter(
              series: const <List<PlotPoint>>[],
              scheme: ThemeData().colorScheme,
            ),
          ),
        ),
      ),
    );

    await tester.tap(
      find.byWidgetPredicate(
        (w) => w is DialIcon && w.glyph == Dial.fullscreen,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ChartFullscreenPage), findsOneWidget);
  });

  testWidgets('plot full-screen page hosts and preserves the plot viewport', (
    tester,
  ) async {
    const viewport = PlotViewport(xMin: -20, xMax: 20, yMin: -5, yMax: 5);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: buildAppTheme(Brightness.light),
          home: const PlotFullscreenPage(initialViewport: viewport),
        ),
      ),
    );

    expect(find.byType(InteractivePlotView), findsOneWidget);
    expect(find.byType(ClipRRect), findsWidgets);
    final plotState = tester.state<InteractivePlotViewState>(
      find.byType(InteractivePlotView),
    );
    expect(plotState.viewport, viewport);
  });
}
