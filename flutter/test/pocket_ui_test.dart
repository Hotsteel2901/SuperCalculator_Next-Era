import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supercalculator_next_era/core/history/history_repository.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';
import 'package:supercalculator_next_era/core/ui/expressive/expressive_widgets.dart';
import 'package:supercalculator_next_era/core/ui/flight.dart';
import 'package:supercalculator_next_era/features/plotting/quick_input_panel.dart';
import 'package:supercalculator_next_era/features/plotting/symbol_catalog.dart';
import 'package:supercalculator_next_era/features/pocket/pocket_page.dart';
import 'package:supercalculator_next_era/features/pocket/pocket_session.dart';
import 'package:supercalculator_next_era/features/settings/settings_page.dart';
import 'package:supercalculator_next_era/l10n/generated/app_localizations.dart';
import 'package:supercalculator_next_era/l10n/math_strings.dart';

import 'support/workbench.dart';

Future<void> hit(WidgetTester t, String key) async {
  final target = keyed(key);
  expect(target, findsOneWidget, reason: key);
  if (target.hitTestable().evaluate().isEmpty) await reveal(t, target);
  expect(target.hitTestable(), findsOneWidget, reason: key);
  await t.tap(target);
  await frames(t, 3);
  expect(t.takeException(), isNull, reason: key);
}

Future<void> ctrl(WidgetTester t, LogicalKeyboardKey key) async {
  await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await t.sendKeyEvent(key);
  await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await frames(t, 5);
}

Future<void> keys(WidgetTester t, String input, {bool quick = false}) async {
  for (final k in input.split(' ')) {
    await hit(t, '${quick ? 'quick' : 'key'}:$k');
  }
}

const zh = AppSettings(locale: AppLocale.simplifiedChinese);
ProviderContainer scope(WidgetTester t) => ProviderScope.containerOf(
  t.element(find.byType(PocketPage)),
  listen: false,
);
PocketSession session(WidgetTester t) => scope(t).read(pocketSessionProvider);
String result(WidgetTester t) => t.widget<Text>(keyed('desk-result')).data!;

void main() {
  testWidgets(
    'phone: dashboard → calculator → tape; cancellation and commits unwind one level',
    (t) async {
      final back = await bootWorkbench(
        t,
        size: const Size(390, 700),
        settings: zh,
      );
      final source = t.getRect(keyed('pocket-card'));
      await t.tap(keyed('pocket-card'));
      await frames(t);
      expect(back.current?.settings.name, '/calculator');
      expect(find.byType(SharedFlight), findsOneWidget);
      await keys(t, '2 0 0 + 1 0 % =');
      expect(result(t), '220');
      await keys(t, '=');
      expect(result(t), '240');
      final history = scope(t).read(calculationHistoryProvider);
      expect(history.first.result, '240');
      expect(history[1].result, '220');
      await hit(t, 'desk-tape');
      expect(keyed('desk-entry-1'), findsOneWidget);
      await begin(t);
      await seek(t, .72);
      await end(t);
      expect(keyed('desk-entry-1'), findsOneWidget);
      await begin(t);
      await seek(t, .63);
      await end(t, commit: true);
      expect(keyed('desk-entry-1'), findsNothing);
      expect(back.current?.settings.name, '/calculator');
      await hit(t, 'desk-tape');
      await hit(t, 'desk-entry-1');
      expect(session(t).text, history[1].expression);
      expect(result(t), '220');
      await hit(t, 'desk-tape');
      await hit(t, 'recall-value-0');
      expect(session(t).text, '240');
      await hit(t, 'desk-tools');
      await ordinary(t);
      expect(back.current?.settings.name, '/calculator');
      await begin(t);
      await seek(t, .42);
      await end(t);
      expect(find.byType(PocketPage), findsOneWidget);
      await begin(t);
      await seek(t, .7);
      await end(t, commit: true);
      expect(back.current?.settings.name, '/home');
      expect(t.getRect(keyed('pocket-card')), source);
      await openControl(t, keyed('pocket-card'));
      expect(result(t), '240');
    },
  );
  testWidgets(
    '360 CSS-equivalent width: scientific bank and grouped inputs, undo/redo, keyboard shortcuts',
    (t) async {
      await bootWorkbench(
        t,
        size: const Size(360, 600),
        settings: zh.copyWith(startPage: StartPage.calculator),
      );
      await keys(t, '2 + 3');
      await hit(t, 'mode-scientific');
      expect(session(t).text, '2+3');
      await keys(t, '* 4 =');
      expect(result(t), '14');
      await keys(t, 'AC sin 3 0 ) =');
      expect(result(t), '0.5');
      await hit(t, 'angle-toggle');
      expect(session(t).degrees, isFalse);
      expect(session(t).text, 'sin(30)');
      await hit(t, 'bank-1');
      await keys(t, 'AC asin 1 ) =');
      expect(double.parse(result(t)), closeTo(1.5707963, .000001));
      await hit(t, 'bank-2');
      await keys(t, 'AC ncr 6');
      await t.sendKeyEvent(LogicalKeyboardKey.tab);
      await frames(t, 3);
      await keys(t, '2 ) =');
      expect(result(t), '15');
      await hit(t, 'mode-standard');
      await keys(t, 'AC 9 MS AC MR + 3 =');
      expect(result(t), '12');
      await t.sendKeyEvent(LogicalKeyboardKey.f9);
      await frames(t);
      expect(result(t), '-12');
      await ctrl(t, LogicalKeyboardKey.keyZ);
      expect(result(t), '12');
      await ctrl(t, LogicalKeyboardKey.keyY);
      expect(result(t), '-12');
    },
  );
  testWidgets(
    'desktop: keyboard, clipboard normalized once, Ctrl+I, no auto-save and correct history scope',
    (t) async {
      await bootWorkbench(
        t,
        size: const Size(1280, 760),
        settings: zh.copyWith(
          startPage: StartPage.calculator,
          autoSaveHistory: false,
          themeMode: AppThemeMode.dark,
        ),
      );
      String? clipboard = '２＋３×４';
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.getData') return {'text': clipboard};
            if (call.method == 'Clipboard.setData') {
              clipboard =
                  (call.arguments as Map<String, Object?>)['text'] as String;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await ctrl(t, LogicalKeyboardKey.keyV);
      expect(session(t).text, '2+3*4');
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await frames(t);
      expect(result(t), '14');
      await ctrl(t, LogicalKeyboardKey.keyC);
      expect(clipboard, '14');
      expect(scope(t).read(calculationHistoryProvider), isEmpty);
      await ctrl(t, LogicalKeyboardKey.keyI);
      expect(find.byType(QuickInputPanel), findsOneWidget);
      await frames(t);
      await ordinary(t);
      expect(find.byType(QuickInputPanel), findsNothing);
      await hit(t, 'desk-tools');
      await t.enterText(keyed('word-a'), '127');
      await frames(t);
      expect(find.text('7F'), findsOneWidget);
      await t.tap(find.text('统计').hitTestable().last);
      await frames(t);
      await t.enterText(keyed('stat-data'), '1，2，3');
      await frames(t);
      expect(find.text('2.0'), findsWidgets);
    },
  );
  for (final size in [const Size(740, 360), const Size(360, 610)]) {
    testWidgets(
      'numeric shelf keeps digits and submit directly tappable at $size',
      (t) async {
        await bootWorkbench(
          t,
          size: size,
          settings: zh.copyWith(startPage: StartPage.calculator),
        );
        await hit(t, 'desk-assist');
        await frames(t);
        for (final key in [
          'quick:7',
          'quick:0',
          'quick:E',
          'quick:ratio',
          'assist-submit',
        ]) {
          expect(keyed(key).hitTestable(), findsOneWidget, reason: key);
          final rect = t.getRect(keyed(key));
          expect(rect.top, greaterThanOrEqualTo(0), reason: key);
          expect(rect.bottom, lessThanOrEqualTo(size.height), reason: key);
        }
        for (final id in [
          'quick:1',
          'quick:0',
          'quick:+',
          'quick:4',
          'assist-submit',
        ]) {
          await t.tap(keyed(id));
          await frames(t, 4);
        }
        await frames(t);
        expect(result(t), '14');
        expect(t.takeException(), isNull);
      },
    );
  }
  testWidgets(
    'quick number pad: continuous digits, exponent, fraction template and live Submit',
    (t) async {
      await bootWorkbench(
        t,
        size: const Size(390, 820),
        settings: zh.copyWith(startPage: StartPage.calculator),
      );
      await hit(t, 'desk-assist');
      await frames(t);
      await keys(t, 'ratio 1 next 4 ) + 2 E - 2', quick: true);
      expect(session(t).text, '(1)/(4)+2E-2');
      expect(t.widget<Text>(keyed('quick-preview')).data, contains('0.27'));
      await hit(t, 'assist-submit');
      await frames(t);
      expect(find.byType(QuickInputPanel), findsNothing);
      expect(result(t), '0.27');
      expect(scope(t).read(calculationHistoryProvider).first.result, '0.27');
    },
  );
  testWidgets(
    'quick number pad: repair preview, explicit Alt+1 adoption and undo; composition safe',
    (t) async {
      await bootWorkbench(
        t,
        size: const Size(360, 700),
        settings: zh.copyWith(startPage: StartPage.calculator),
      );
      await hit(t, 'desk-assist');
      await frames(t);
      final d = session(t);
      await t.enterText(keyed('assistant-editor'), 'sqtr(16)');
      await frames(t);
      expect(d.text, 'sqtr(16)');
      expect(keyed('repair-0'), findsWidgets);
      await hit(t, 'assist-numbers');
      await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.digit1);
      await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await frames(t);
      expect(d.text, 'sqrt(16)');
      await ctrl(t, LogicalKeyboardKey.keyZ);
      expect(d.text, 'sqtr(16)');
      await ctrl(t, LogicalKeyboardKey.keyY);
      expect(d.text, 'sqrt(16)');
      const composing = TextEditingValue(
        text: '拼',
        selection: TextSelection.collapsed(offset: 1),
        composing: TextRange(start: 0, end: 1),
      );
      d.editor.value = composing;
      await frames(t);
      expect(find.textContaining('输入法组词'), findsOneWidget);
      await keys(t, '2', quick: true);
      expect(d.editor.value, composing);
      d.editor.value = const TextEditingValue(
        text: '3',
        selection: TextSelection.collapsed(offset: 1),
      );
      await frames(t);
      await keys(t, '+ 4', quick: true);
      expect(d.text, '3+4');
    },
  );
  for (final entry in [
    (280, 560, 1.45, AppThemeMode.dark),
    (320, 640, 1.25, AppThemeMode.light),
    (360, 600, 1.0, AppThemeMode.light),
    (390, 700, 1.0, AppThemeMode.dark),
    (390, 680, 1.45, AppThemeMode.light),
  ]) {
    final (w, h, scale, mode) = entry;
    testWidgets(
      'aligned Prism phone rows: $w × $h @ $scale $mode, correct switch toggles only',
      (t) async {
        final settings = zh.copyWith(
          themeMode: mode,
          textScale: scale,
          cornerStyle: CornerStyle.squircle,
        );
        await bootWorkbench(
          t,
          size: Size(w.toDouble(), h.toDouble()),
          settings: settings,
        );
        await openControl(t, keyed('home-settings'));
        final context = t.element(find.byType(SettingsPage));
        final labels = AppLocalizations.of(context);
        final container = ProviderScope.containerOf(context, listen: false);
        const switches = ['加粗文字', '高对比度', '更大的触控区域', '工具提示', '自动保存计算记录'];
        final controls = [...switches, '清空历史', labels.appTitle];
        List<bool> flags() {
          final s = container.read(appSettingsProvider);
          return [
            s.boldText,
            s.highContrast,
            s.largeTouchTargets,
            s.showTooltips,
            s.autoSaveHistory,
          ];
        }

        for (final (index, title) in controls.indexed) {
          final row = keyed('setting:$title'), trail = keyed('trailing:$title');
          expect(row, findsOneWidget, reason: title);
          await t.ensureVisible(row);
          await frames(t, 5);
          final rowRect = t.getRect(row), end = t.getRect(trail);
          final titleRect = t.getRect(
            find.descendant(of: row, matching: find.text(title)).first,
          );
          final tile = t.widget<SettingsTile>(
            find.ancestor(of: row, matching: find.byType(SettingsTile)).first,
          );
          final block = tile.subtitle == null
              ? titleRect
              : titleRect.expandToInclude(
                  t.getRect(
                    find
                        .descendant(
                          of: row,
                          matching: find.text(tile.subtitle!),
                        )
                        .first,
                  ),
                );
          expect(
            t.getSize(trail).width,
            greaterThanOrEqualTo(48),
            reason: title,
          );
          expect(t.getSize(trail).height, greaterThanOrEqualTo(48));
          expect(end.left, greaterThanOrEqualTo(block.right), reason: title);
          expect(
            (block.center.dy - end.center.dy).abs(),
            lessThan(5),
            reason: '$title $block $end',
          );
          expect(
            (rowRect.center.dy - end.center.dy).abs(),
            lessThan(3),
            reason: title,
          );
          expect(rowRect.bottom, lessThanOrEqualTo(h + 1));
          if (index < switches.length) {
            final before = flags();
            await t.tapAt(end.center);
            await frames(t, 6);
            final expected = List.of(before);
            expected[index] = !expected[index];
            expect(
              flags(),
              expected,
              reason: '$title must not toggle another row',
            );
            await t.tapAt(t.getCenter(trail));
            await frames(t, 6);
            expect(flags(), before);
          }
          expect(t.takeException(), isNull);
        }
        await openControl(t, keyed('settings-about'));
        expect(find.textContaining('8.0.0'), findsWidgets);
      },
    );
  }
  for (final size in [
    const Size(280, 530),
    const Size(740, 360),
    const Size(1180, 790),
  ]) {
    testWidgets('large text reduced motion and keyboard insets: $size', (
      t,
    ) async {
      await bootWorkbench(
        t,
        size: size,
        settings: zh.copyWith(
          startPage: StartPage.calculator,
          largeTouchTargets: true,
          textScale: 1.4,
          themeMode: AppThemeMode.dark,
          reduceMotion: ReduceMotionPreference.reduce,
        ),
      );
      await hit(t, 'mode-scientific');
      await keys(t, '2 ^ 3 =');
      expect(result(t), '8');
      await hit(t, 'desk-assist');
      await frames(t);
      t.view.viewInsets = FakeViewPadding(bottom: size.height * .35);
      addTearDown(t.view.resetViewInsets);
      await frames(t);
      expect(t.takeException(), isNull);
      t.view.resetViewInsets();
      await frames(t);
      await hit(t, 'assist-symbols');
      expect(t.takeException(), isNull);
    });
  }
  test(
    'all C diagnostics, symbols, localized presentation and no key drift',
    () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      final zh = await AppLocalizations.delegate.load(const Locale('zh'));
      final keys = [
        for (final name in ['en', 'zh'])
          (jsonDecode(File('lib/l10n/app_$name.arb').readAsStringSync())
                  as Map<String, Object?>)
              .keys
              .where((x) => !x.startsWith('@'))
              .toSet(),
      ];
      expect(keys[0], keys[1]);
      expect(keys[0].length, greaterThan(1150));
      final native = RegExp(r'set_error\(\s*"([^"]+)"')
          .allMatches(File('../calc_core.c').readAsStringSync())
          .map((m) => m[1]!)
          .toSet();
      expect(native.length, greaterThanOrEqualTo(133));
      for (final message in native) {
        expect(
          zh.backendError(message),
          matches(RegExp(r'[\u4e00-\u9fff]')),
          reason: message,
        );
        expect(en.backendError(message), message);
      }
      for (final symbol in SymbolCatalog.all) {
        expect(
          zh.symbolTitle(symbol.descriptionEn),
          symbol.descriptionZh,
          reason: symbol.id,
        );
      }
      expect(zh.mathTerm('spmv'), '稀疏矩阵乘向量');
      expect(
        zh.backendError('The equation solver did not converge.'),
        '方程求解未收敛。',
      );
      expect(zh.historyTitle('linear fit: 1,2;3,4'), '线性拟合：1,2;3,4');
      expect(
        zh.mathOutput('mean = 2, median = 3, sd = 0.1'),
        '平均值 = 2, 中位数 = 3, 标准差 = 0.1',
      );
      expect(zh.mathOutput('1+sin(t)'), '1+sin(t)');
      expect(zh.mathTerm('kWh'), 'kWh');
      expect(en.backendError('括号不匹配。'), contains('bracket'));
    },
  );
}
