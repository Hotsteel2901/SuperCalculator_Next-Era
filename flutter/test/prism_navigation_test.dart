import 'package:supercalculator_next_era/core/ui/dial.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;
import 'package:supercalculator_next_era/core/history/history_repository.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';
import 'package:supercalculator_next_era/core/ui/flight.dart';
import 'package:supercalculator_next_era/core/ui/prism_field.dart';
import 'package:supercalculator_next_era/features/history/history_page.dart';
import 'package:supercalculator_next_era/features/home/home_page.dart';
import 'package:supercalculator_next_era/features/plotting/plot_page.dart';
import 'package:supercalculator_next_era/features/plotting/quick_input_panel.dart';

import 'support/workbench.dart';

void main() {
  testWidgets(
    'Prism entry: ten module cards open their real pages and return to the same anchor',
    (tester) async {
      final back = await bootWorkbench(tester);
      expect(find.byType(p.NavigationDock), findsOneWidget);
      expect(find.byType(p.TextField), findsWidgets);
      expect(find.byType(p.Card), findsWidgets);
      expect(back.current?.isFirst, isTrue);
      await begin(tester, claim: false);
      await end(tester);
      for (final path in [
        '/plotting',
        '/calculus',
        '/equations',
        '/ode',
        '/signals',
        '/data-analysis',
        '/statistics',
        '/linear-algebra',
        '/tools',
        '/advanced-tools',
      ]) {
        final link = keyed('module:$path');
        await reveal(tester, link);
        final rect = tester.getRect(link);
        final source = tester.state<FlightAnchorState>(
          find.descendant(of: link, matching: find.byType(FlightAnchor)).first,
        );
        await tester.tap(link);
        await tester.tap(link);
        await frames(tester);
        expect(back.current?.settings.name, path);
        final flight = tester.widget<SharedFlight>(
          find.byType(SharedFlight).last,
        );
        expect(flight.liveSource, same(source));
        await ordinary(tester);
        expect(find.byType(HomePage), findsOneWidget);
        expect(tester.getRect(link), rect);
      }
    },
  );

  testWidgets(
    'Android channel seeks both ways, cancels at 100%, commits from partial progress',
    (tester) async {
      final back = await bootWorkbench(tester);
      final link = keyed('module:/calculus');
      await openControl(tester, link);
      final route = back.current!;
      await begin(tester);
      for (final progress in [.25, .83, .44, 1.0]) {
        await seek(tester, progress);
        expect(route.animation!.value, closeTo(1 - progress, .002));
        expect(route.isCurrent, isTrue);
      }
      await end(tester);
      expect(back.current, same(route));
      expect(route.animation!.value, 1);
      expect(back.busy, isFalse);
      tester.view.physicalSize = const Size(1130, 820);
      await frames(tester);
      expect(back.current, same(route));
      expect(find.byType(p.NavigationSidebar), findsOneWidget);
      await begin(tester, edge: 1);
      await seek(tester, .68, edge: 1);
      await backEvent(tester, 'commitBackGesture');
      expect(route.animation!.value, lessThan(.34));
      await frames(tester);
      expect(back.current?.settings.name, '/home');
      expect(back.busy, isFalse);
      expect(find.byType(HomePage), findsOneWidget);
    },
  );

  testWidgets(
    'filtered More keeps its row and consumes one inline layer per back',
    (tester) async {
      final back = await bootWorkbench(tester);
      await tester.tap(find.text('More').last);
      await frames(tester);
      final search = keyed('section-search');
      await tester.enterText(search, 'calc');
      await frames(tester);
      final row = keyed('more:/calculus');
      final rect = tester.getRect(row);
      await tester.tap(row);
      await frames(tester);
      expect(back.current?.settings.name, '/calculus');
      await begin(tester);
      await seek(tester, .6);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/sections');
      expect(tester.getRect(row), rect);
      expect(find.text('calc'), findsOneWidget);
      await begin(tester);
      await seek(tester, .7);
      await end(tester);
      expect(find.text('calc'), findsOneWidget);
      await ordinary(tester);
      expect(find.text('calc'), findsNothing);
      expect(back.current?.settings.name, '/sections');
      await ordinary(tester);
      expect(back.current?.settings.name, '/home');
    },
  );

  testWidgets(
    'a first edit guards the form; cancel or dismiss the confirmation does not pop the page',
    (tester) async {
      final back = await bootWorkbench(tester);
      await openControl(tester, keyed('module:/calculus'));
      await tester.enterText(find.byType(WorkbenchField).first, 'x+42');
      await frames(tester);
      expect(back.current?.popDisposition, RoutePopDisposition.doNotPop);
      await begin(tester, claim: false);
      await end(tester, commit: true);
      expect(find.byType(p.AlertDialog), findsOneWidget);
      await begin(tester);
      await seek(tester, .74);
      await end(tester);
      expect(find.text('Discard these inputs?'), findsOneWidget);
      await begin(tester);
      await seek(tester, .65);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/calculus');
      expect(find.text('x+42'), findsOneWidget);
      await ordinary(tester);
      await tester.tap(find.text('Keep editing'));
      await frames(tester);
      expect(find.text('x+42'), findsOneWidget);
      await ordinary(tester);
      await tester.tap(find.text('Discard'));
      await frames(tester);
      expect(back.current?.settings.name, '/home');
    },
  );

  testWidgets('settings filter, reset dialog and About form distinct layers', (
    tester,
  ) async {
    final back = await bootWorkbench(tester);
    await openControl(tester, keyed('home-settings'));
    await openControl(tester, keyed('settings-search'));
    await tester.enterText(find.byType(WorkbenchField).first, 'color');
    await frames(tester);
    await begin(tester);
    await seek(tester, .5);
    await end(tester);
    expect(find.text('color'), findsOneWidget);
    await begin(tester);
    await end(tester, commit: true);
    expect(find.text('color'), findsNothing);
    expect(back.current?.settings.name, '/settings');
    await openControl(tester, keyed('settings-reset'));
    expect(find.byType(p.AlertDialog), findsOneWidget);
    await ordinary(tester);
    expect(back.current?.settings.name, '/settings');
    await openControl(tester, keyed('settings-about'));
    expect(back.current?.settings.name, '/settings/about');
    await ordinary(tester);
    expect(back.current?.settings.name, '/settings');
  });

  testWidgets(
    'quick decimal and root modal on phone retain live editor across a cancelled back',
    (tester) async {
      final back = await bootWorkbench(tester, size: const Size(320, 700));
      await tester.enterText(keyed('quick-expression'), '0.1+0.2');
      await frames(tester);
      expect(find.textContaining('= 0.3'), findsWidgets);
      await tester.tap(
        find
            .byWidgetPredicate((w) => w is DialIcon && w.glyph == Dial.dialpad)
            .first,
      );
      await frames(tester);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await begin(tester);
      await seek(tester, .8);
      await end(tester);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await begin(tester);
      await seek(tester, .5);
      await end(tester, commit: true);
      expect(find.byType(QuickInputPanel), findsNothing);
      expect(back.current?.settings.name, '/home');
      expect(find.textContaining('= 0.3'), findsWidgets);
    },
  );

  testWidgets(
    'dark desktop docks, system back and fullscreen never close the graph underneath',
    (tester) async {
      final back = await bootWorkbench(
        tester,
        size: const Size(1366, 900),
        settings: const AppSettings(
          locale: AppLocale.english,
          themeMode: AppThemeMode.dark,
          startPage: StartPage.plotting,
          quickPanelLayout: QuickPanelLayout.sidePanel,
        ),
      );
      expect(find.byType(PlotPage), findsOneWidget);
      expect(find.byType(SharedFlight), findsNothing);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyI);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await frames(tester);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await begin(tester);
      await seek(tester, .5);
      await end(tester);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await ordinary(tester);
      expect(find.byType(QuickInputPanel), findsNothing);
      await openControl(tester, keyed('plot-fullscreen'));
      expect(back.current?.settings.name, '/plotting/fullscreen');
      await begin(tester);
      await seek(tester, .6);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/plotting');
      expect(find.byType(PlotPage), findsOneWidget);
    },
  );

  testWidgets(
    'reduced motion + Chinese + high contrast keeps one-step ordinary back',
    (tester) async {
      final back = await bootWorkbench(
        tester,
        size: const Size(320, 720),
        settings: const AppSettings(
          locale: AppLocale.simplifiedChinese,
          themeMode: AppThemeMode.dark,
          textScale: 1.3,
          highContrast: true,
          largeTouchTargets: true,
          reduceMotion: ReduceMotionPreference.reduce,
        ),
      );
      await openControl(tester, keyed('module:/calculus'));
      expect(find.byType(SharedFlight), findsNothing);
      await begin(tester, claim: false);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/home');
    },
  );

  testWidgets(
    'nonlinear interrupted press, drag cancellation, keyboard activation and platform registration',
    (tester) async {
      final lifecycle = tester.binding.lifecycleState;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          lifecycle ?? AppLifecycleState.detached,
        ),
      );
      final states = <bool>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
          states.add(call.arguments as bool);
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final back = await bootWorkbench(tester);
      final link = keyed('module:/calculus');
      await reveal(tester, link);
      double scale() => tester
          .widget<Transform>(
            find.descendant(of: link, matching: find.byType(Transform)).first,
          )
          .transform
          .storage[0];
      final first = await tester.startGesture(tester.getCenter(link));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 95));
      expect(scale(), lessThan(.99));
      await first.cancel();
      await tester.pump(const Duration(milliseconds: 25));
      final interrupted = scale();
      final second = await tester.startGesture(tester.getCenter(link));
      await tester.pump();
      expect(scale(), closeTo(interrupted, .001));
      await second.moveBy(const Offset(56, 4));
      await second.up();
      await frames(tester);
      expect(scale(), closeTo(1, .001));
      expect(back.current?.settings.name, '/home');
      final target = find
          .descendant(of: link, matching: find.byType(GestureDetector))
          .first;
      Focus.of(tester.element(target)).requestFocus();
      await frames(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await frames(tester);
      expect(back.current?.settings.name, '/calculus');
      expect(states.last, isTrue);
      await ordinary(tester);
      expect(states.last, isFalse);
      expect(back.current?.settings.name, '/home');
    },
  );

  testWidgets(
    'duplicate results route by instance and degrade after the tapped record disappears',
    (tester) async {
      final back = await bootWorkbench(
        tester,
        size: const Size(320, 720),
        settings: const AppSettings(
          locale: AppLocale.english,
          startPage: StartPage.history,
        ),
      );
      final scope = ProviderScope.containerOf(
        tester.element(find.byType(HistoryPage)),
        listen: false,
      );
      final history = scope.read(calculationHistoryProvider.notifier);
      final long = '1' * 150;
      history.add(expression: 'duplicate', result: long, backend: 'first');
      history.add(expression: 'duplicate', result: long, backend: 'second');
      await frames(tester);
      final item = find.text('duplicate').last;
      final origin = tester.state<FlightAnchorState>(
        find.ancestor(of: item, matching: find.byType(FlightAnchor)).first,
      );
      await openControl(tester, item);
      expect(back.current?.settings.name, '/history/result');
      expect(find.textContaining('first ·'), findsOneWidget);
      expect(find.textContaining('second ·'), findsNothing);
      final flight = tester.widget<SharedFlight>(
        find.byType(SharedFlight).last,
      );
      expect(flight.liveSource, same(origin));
      history.removeAt(1);
      await begin(tester);
      await seek(tester, .7);
      await frames(tester, 2);
      expect(flight.liveSource, isNull);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/history');
      expect(find.text('duplicate'), findsOneWidget);
    },
  );

  testWidgets(
    'Prism option sheet cancels, keeps selection, changes by keyboard and guards changes',
    (tester) async {
      final back = await bootWorkbench(tester);
      await openControl(tester, keyed('module:/ode'));
      final choice = find.byType(WorkbenchChoice<String>).first;
      await openControl(tester, choice);
      expect(back.current?.settings.name, '/choice');
      await begin(tester);
      await seek(tester, .4);
      await end(tester);
      expect(find.text('Euler'), findsOneWidget);
      await ordinary(tester);
      expect(back.current?.settings.name, '/ode');
      expect(find.text('Euler'), findsNothing);
      await openControl(tester, choice);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await frames(tester);
      expect(back.current?.settings.name, '/ode');
      expect(find.text('Euler'), findsOneWidget);
      expect(back.current?.popDisposition, RoutePopDisposition.doNotPop);
      await openControl(tester, choice);
      await tester.tap(find.text('RK4').last);
      await frames(tester);
      expect(back.current?.popDisposition, RoutePopDisposition.pop);
    },
  );

  testWidgets(
    'dialog submit closes only the root overlay before opening the live graph',
    (tester) async {
      final back = await bootWorkbench(
        tester,
        size: const Size(920, 820),
        settings: const AppSettings(
          locale: AppLocale.english,
          quickPanelLayout: QuickPanelLayout.dialog,
        ),
      );
      await tester.enterText(keyed('quick-expression'), 'sin(x)');
      await frames(tester);
      await tester.tap(
        find
            .byWidgetPredicate((w) => w is DialIcon && w.glyph == Dial.dialpad)
            .first,
      );
      await frames(tester);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await tester.tap(
        find
            .byWidgetPredicate(
              (w) => w is DialIcon && w.glyph == Dial.playArrow,
            )
            .last,
      );
      await frames(tester, 14);
      expect(back.current?.settings.name, '/plotting');
      expect(find.text('sin(x)'), findsWidgets);
      await ordinary(tester);
      expect(back.current?.settings.name, '/home');
      expect(find.text('sin(x)'), findsWidgets);
    },
  );

  testWidgets('About loads the pinned local license and dismisses one layer', (
    tester,
  ) async {
    final back = await bootWorkbench(tester);
    await openControl(tester, keyed('home-about'));
    await openControl(tester, keyed('prism-licenses'));
    expect(back.current?.settings.name, '/settings/about/prism');
    for (
      var attempt = 0;
      attempt < 20 &&
          find.textContaining('The vendored runtime').evaluate().isEmpty;
      attempt++
    ) {
      await tester.runAsync(
        () async => Future<void>.delayed(const Duration(milliseconds: 18)),
      );
      await tester.pump();
    }
    expect(find.textContaining('The vendored runtime'), findsOneWidget);
    await ordinary(tester);
    expect(back.current?.settings.name, '/settings/about');
  });

  testWidgets(
    'live calculus action writes the derivative and exposes that exact history record',
    (tester) async {
      final back = await bootWorkbench(tester);
      final scope = ProviderScope.containerOf(
        tester.element(find.byType(HomePage)),
        listen: false,
      );
      await openControl(tester, keyed('module:/calculus'));
      final action = find.text('Derivative').first;
      await reveal(tester, action);
      await tester.runAsync(() async {
        await tester.tap(action);
        for (
          var i = 0;
          i < 30 && scope.read(calculationHistoryProvider).isEmpty;
          i++
        ) {
          await Future<void>.delayed(const Duration(milliseconds: 18));
        }
      });
      await frames(tester);
      final entry = scope.read(calculationHistoryProvider).first;
      expect(double.parse(entry.result), closeTo(.540302305868, .00001));
      expect(entry.expression, 'DERIVATIVE: sin(x)');
      await ordinary(tester);
      expect(back.current?.settings.name, '/home');
      await openControl(tester, keyed('history-card'));
      expect(find.text(entry.expression), findsOneWidget);
      await openControl(tester, find.text(entry.expression));
      await begin(tester);
      await seek(tester, .8);
      await end(tester, commit: true);
      expect(back.current?.settings.name, '/history');
    },
  );

  testWidgets(
    '320-wide large-type app keeps controls operable and supports an IME inset',
    (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.75;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final back = await bootWorkbench(
        tester,
        size: const Size(320, 700),
        settings: const AppSettings(
          locale: AppLocale.simplifiedChinese,
          largeTouchTargets: true,
        ),
      );
      await tester.enterText(keyed('quick-expression'), '42');
      tester.view.viewInsets = const FakeViewPadding(bottom: 252);
      addTearDown(tester.view.resetViewInsets);
      await frames(tester);
      expect(find.byType(p.NavigationDock), findsNothing);
      expect(find.textContaining('= 42'), findsWidgets);
      tester.view.resetViewInsets();
      await frames(tester);
      expect(find.byType(p.NavigationDock), findsOneWidget);
      for (final path in [
        '/calculus',
        '/equations',
        '/ode',
        '/plotting',
        '/signals',
        '/linear-algebra',
        '/tools',
        '/advanced-tools',
        '/statistics',
        '/data-analysis',
      ]) {
        await openControl(tester, keyed('module:$path'));
        expect(back.current?.settings.name, path);
        await ordinary(tester);
      }
      await openControl(tester, keyed('home-settings'));
      expect(back.current?.settings.name, '/settings');
    },
  );
}
