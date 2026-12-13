// SuperCalculator, 2026-12-13: web-safe shortcut selection.
import 'package:flutter/foundation.dart' show defaultTargetPlatform;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

SingleActivator controlSingleActivator(LogicalKeyboardKey trigger) {
  final control = defaultTargetPlatform != TargetPlatform.macOS;
  return SingleActivator(trigger, control: control, meta: !control);
}
