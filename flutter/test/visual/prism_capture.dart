// Opt-in Flutter-engine evidence. Not included in the automatic test suite.
// SC_CAPTURE=/absolute/output SC_VIDEO=1 flutter test test/visual/prism_capture.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';
import 'package:supercalculator_next_era/core/ui/flight.dart';

import '../support/workbench.dart';

final _output = Platform.environment['SC_CAPTURE']!;
final _font =
    Platform.environment['SC_TEXT_FONT'] ?? 'assets/fonts/SCWorkbench.otf';
final _frames = Platform.environment['SC_VIDEO'] == '1';

Future<void> _fonts() async {
  Future<void> load(String family, String path) async {
    final loader = FontLoader(family);
    final bytes = await File(path).readAsBytes();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    await loader.load();
  }

  for (final family in ['Roboto', 'monospace', 'sans-serif', 'Noto Sans SC']) {
    await load(family, _font);
  }
  final sdk = Platform.environment['FLUTTER_ROOT']!;
  await load(
    'MaterialIcons',
    '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  Directory('$_output/sequence').createSync(recursive: true);
}

class _Capture {
  _Capture(this.tester);
  final WidgetTester tester;
  final key = GlobalKey();
  int index = 0;
  Future<void> save(String name, {double ratio = 2}) async {
    final box =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final success = await tester.runAsync(() async {
      final image = await box.toImage(pixelRatio: ratio);
      final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
      await File('$_output/$name.png').writeAsBytes(bytes.buffer.asUint8List());
      image.dispose();
      return true;
    });
    expect(success, isTrue);
  }

  Future<void> play(int count) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(microseconds: 33333));
      if (_frames) {
        await save('sequence/${(index++).toString().padLeft(4, '0')}');
      }
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_fonts);
  testWidgets(
    'Dial v8: home, percent, tape, science, panel, cancel and commit',
    (tester) async {
      final shot = _Capture(tester);
      final back = await bootWorkbench(
        tester,
        captureKey: shot.key,
        settings: const AppSettings(
          locale: AppLocale.simplifiedChinese,
          seedPalette: SeedPalette.teal,
          monetEnabled: false,
        ),
      );
      final source = keyed('pocket-card');
      final bounds = tester.getRect(source);
      Future<void> press(String id, [int settle = 5]) async {
        final f = keyed(id);
        expect(f, findsOneWidget);
        final g = await tester.startGesture(tester.getCenter(f));
        await shot.play(3);
        await g.up();
        await tester.pump();
        await shot.play(settle);
        expect(tester.takeException(), isNull);
      }

      await shot.play(19);
      final interrupt = await tester.startGesture(bounds.center);
      await shot.play(4);
      await interrupt.cancel();
      await shot.play(3);
      await press('pocket-card', 22);
      expect(back.current?.settings.name, '/calculator');
      expect(find.byType(SharedFlight), findsOneWidget);
      for (final key in '2 0 0 + 1 0 % ='.split(' ')) {
        await press('key:$key', 4);
      }
      expect(tester.widget<Text>(keyed('desk-result')).data, '220');
      await shot.play(16);
      await press('key:=', 14);
      expect(tester.widget<Text>(keyed('desk-result')).data, '240');
      await press('desk-tape', 14);
      await press('desk-entry-1', 12);
      await press('mode-scientific', 18);
      await press('key:AC', 5);
      await press('desk-assist', 17);
      for (final key in '2 . 5 E 3'.split(' ')) {
        await press('quick:$key', 4);
      }
      await shot.play(12);
      await press('assist-submit', 22);
      expect(tester.widget<Text>(keyed('desk-result')).data, '2500');
      await begin(tester);
      for (var i = 1; i <= 16; i++) {
        await seek(tester, i * .039);
        await shot.play(1);
      }
      for (var i = 1; i <= 7; i++) {
        await seek(tester, (16 - i) * .039);
        await shot.play(1);
      }
      await backEvent(tester, 'cancelBackGesture');
      await shot.play(19);
      expect(back.current?.settings.name, '/calculator');
      await begin(tester, edge: 1);
      for (var i = 1; i <= 21; i++) {
        await seek(tester, i * .039, edge: 1);
        await shot.play(1);
      }
      await backEvent(tester, 'commitBackGesture');
      await shot.play(26);
      expect(back.current?.settings.name, '/home');
      expect(tester.getRect(source), bounds);
      expect(tester.takeException(), isNull);
    },
    timeout: const Timeout(Duration(minutes: 6)),
  );

  testWidgets('live phone: interrupt, shared push, scrub, cancel and return', (
    tester,
  ) async {
    final shot = _Capture(tester);
    final back = await bootWorkbench(
      tester,
      captureKey: shot.key,
      settings: const AppSettings(locale: AppLocale.simplifiedChinese),
    );
    await shot.save('01-home');
    final link = keyed('module:/calculus');
    await Scrollable.ensureVisible(tester.element(link), alignment: .4);
    await frames(tester);
    final source = tester.getRect(link);
    await shot.save('02-modules');
    await shot.play(14);
    final contact = await tester.startGesture(tester.getCenter(link));
    await shot.play(4);
    await shot.save('03-pressed');
    await contact.cancel();
    await shot.play(3);
    final tap = await tester.startGesture(tester.getCenter(link));
    await shot.play(4);
    await tap.up();
    await tester.pump();
    await shot.play(4);
    await shot.save('04-forward');
    await shot.play(23);
    expect(back.current?.settings.name, '/calculus');
    expect(find.byType(SharedFlight), findsOneWidget);
    await shot.save('05-detail');
    await begin(tester);
    for (var i = 1; i <= 18; i++) {
      await seek(tester, i * .041);
      await shot.play(1);
    }
    await shot.save('06-preview');
    for (var i = 1; i <= 6; i++) {
      await seek(tester, (18 - i) * .041);
      await shot.play(1);
    }
    await backEvent(tester, 'cancelBackGesture');
    await shot.play(23);
    expect(back.current?.settings.name, '/calculus');
    await shot.save('07-cancel');
    await begin(tester, edge: 1);
    for (var i = 1; i <= 23; i++) {
      await seek(tester, i * .035, edge: 1);
      await shot.play(1);
    }
    await shot.save('08-reverse');
    await backEvent(tester, 'commitBackGesture');
    await shot.play(20);
    expect(back.current?.settings.name, '/home');
    expect(tester.getRect(link), source);
    await shot.save('09-return');
    await openControl(tester, keyed('home-settings'));
    await shot.save('10-settings');
    await openControl(tester, keyed('settings-reset'));
    await shot.save('11-dialog');
    await ordinary(tester);
    await ordinary(tester);
    await reveal(tester, keyed('quick-expression'));
    await tester.enterText(keyed('quick-expression'), '0.1+0.2');
    await frames(tester);
    expect(find.textContaining('= 0.3'), findsWidgets);
    await shot.save('12-decimal');
  }, timeout: const Timeout(Duration(minutes: 6)));

  testWidgets('wide dark graph, sidebar and live quick input', (tester) async {
    final shot = _Capture(tester);
    await bootWorkbench(
      tester,
      captureKey: shot.key,
      size: const Size(1440, 960),
      settings: const AppSettings(
        locale: AppLocale.simplifiedChinese,
        themeMode: AppThemeMode.dark,
      ),
    );
    await shot.save('13-dark', ratio: 1);
    await openControl(tester, keyed('plot-card'));
    for (var i = 0; i < 8; i++) {
      await tester.runAsync(
        () async => Future<void>.delayed(const Duration(milliseconds: 24)),
      );
      await frames(tester, 2);
    }
    await shot.save('14-plot', ratio: 1);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyI);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await frames(tester);
    await shot.save('15-dock', ratio: 1);
  });

  testWidgets('narrow dark with reduced motion and enlarged type', (
    tester,
  ) async {
    final shot = _Capture(tester);
    await bootWorkbench(
      tester,
      captureKey: shot.key,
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
    await shot.save('16-narrow');
    await openControl(tester, keyed('module:/calculus'));
    await shot.save('17-narrow-tool');
  });
}
