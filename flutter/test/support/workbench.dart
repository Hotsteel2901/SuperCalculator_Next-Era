import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supercalculator_next_era/app/app.dart';
import 'package:supercalculator_next_era/core/settings/app_settings.dart';
import 'package:supercalculator_next_era/core/ui/back_layers.dart';

Finder keyed(String value) => find.byKey(ValueKey<String>(value));

Future<void> frames(WidgetTester tester, [int count = 9]) async {
  await tester.pump();
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 90));
  }
}

Future<WorkbenchBack> bootWorkbench(
  WidgetTester tester, {
  Size size = const Size(390, 844),
  AppSettings settings = const AppSettings(locale: AppLocale.english),
  Key? captureKey,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  SharedPreferences.setMockInitialValues(<String, Object>{});
  await tester.pumpWidget(
    RepaintBoundary(
      key: captureKey,
      child: ProviderScope(
        overrides: [initialSettingsProvider.overrideWithValue(settings)],
        child: const SuperCalculatorApp(),
      ),
    ),
  );
  await frames(tester, 30);
  expect(tester.takeException(), isNull);
  return tester.widget<BackScope>(find.byType(BackScope)).back;
}

Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await frames(tester);
}

Future<void> openControl(WidgetTester tester, Finder finder) async {
  await reveal(tester, finder);
  await tester.tap(finder);
  await frames(tester);
  expect(tester.takeException(), isNull);
}

// Actual framework entry point used by the Flutter Android embedding. This
// exercises observer arbitration, including the normal pop fallback when no
// observer claims the gesture, not just direct WorkbenchBack callbacks.
Future<Object?> backEvent(
  WidgetTester tester,
  String method, [
  double progress = 0,
  int edge = 0,
]) async {
  const channel = SystemChannels.backGesture;
  Object? result;
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    channel.name,
    channel.codec.encodeMethodCall(
      MethodCall(method, <String, Object?>{
        'progress': progress,
        'swipeEdge': edge,
        'touchOffset': <double>[edge == 0 ? 1 : 389, 320],
      }),
    ),
    (reply) {
      if (reply != null) result = channel.codec.decodeEnvelope(reply);
    },
  );
  await tester.pump();
  return result;
}

Future<void> begin(
  WidgetTester tester, {
  int edge = 0,
  bool claim = true,
}) async {
  expect(await backEvent(tester, 'startBackGesture', 0, edge), claim);
}

Future<void> seek(WidgetTester tester, double value, {int edge = 0}) async {
  await backEvent(tester, 'updateBackGestureProgress', value, edge);
}

Future<void> end(WidgetTester tester, {bool commit = false}) async {
  await backEvent(tester, commit ? 'commitBackGesture' : 'cancelBackGesture');
  await frames(tester);
  expect(tester.takeException(), isNull);
}

Future<void> ordinary(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await frames(tester);
  expect(tester.takeException(), isNull);
}
