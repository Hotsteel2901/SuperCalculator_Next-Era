// Opt-in visual evidence, rendered by the Flutter engine:
// SC_CAPTURE=/absolute/empty/folder flutter test test/visual/unified_workbench_capture.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';

import '../support/workbench.dart';

final _output = Platform.environment['SC_CAPTURE']!;

Future<void> _fonts() async {
  Future<void> load(String family, String path) async {
    final loader = FontLoader(family);
    final bytes = await File(path).readAsBytes();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    await loader.load();
  }

  for (final family in [
    'Roboto',
    'monospace',
    'sans-serif',
    'Noto Sans SC',
    'SCWorkbench',
  ]) {
    await load(family, 'assets/fonts/SCWorkbench.otf');
  }
  await load(
    'MaterialIcons',
    '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
}

Future<void> _save(WidgetTester tester, GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final worked = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1.4);
    final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
    await File('$_output/$name.png').writeAsBytes(bytes.buffer.asUint8List());
    image.dispose();
    return true;
  });
  expect(worked, isTrue);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(_fonts);
  testWidgets('desktop, fullscreen, compact and glass dock evidence', (
    tester,
  ) async {
    final key = GlobalKey();
    await bootWorkbench(
      tester,
      captureKey: key,
      size: const Size(1440, 900),
      settings: const AppSettings(
        startPage: StartPage.plotting,
        locale: AppLocale.simplifiedChinese,
        liquidGlassDock: true,
      ),
    );
    await openControl(tester, find.text('大杂烩'));
    await _save(tester, key, 'engine-desktop-mixed');
    await openControl(tester, find.text('全屏'));
    await _save(tester, key, 'engine-fullscreen-mixed');
    await ordinary(tester);
    tester.view.physicalSize = const Size(390, 844);
    await frames(tester);
    expect(tester.takeException(), isNull);
    await _save(tester, key, 'engine-mobile-glass-dock');
    tester.view.physicalSize = const Size(844, 390);
    await frames(tester);
    expect(tester.takeException(), isNull);
    await _save(tester, key, 'engine-landscape');
  });
}
