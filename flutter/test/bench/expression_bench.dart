import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/compute/computation.dart';
import 'package:supercalculator_next_era/core/compute/expression_intelligence.dart';
import 'package:supercalculator_next_era/core/backend/calc_backend_io.dart';

/// Run explicitly in a clean checkout with the native .so on LD_LIBRARY_PATH.
/// Each case first warms the VM, then reports nine full batches, not a single
/// best observation. Results are descriptive, never flaky clock assertions.
void main() {
  test('bounded evaluator and suggestion benchmark', () async {
    final ffi = FfiCalcBackend.open(workerMode: true);
    addTearDown(ffi.dispose);
    const mixed = 'sin(x/3)+ln(2)*cos(x)+sqrt(2)+sin(pi/6)+3^4';
    final plan = ExpressionEngine.compile(mixed);
    final plain = ExpressionEngine.compile('sin(x)+x*x-3');
    final xs = List<double>.generate(4096, (i) => i / 1000);
    final report = <String, Object>{};
    Future<void> batch(
      String name,
      int count,
      Future<double> Function() run,
    ) async {
      final nanos = <double>[];
      var checksum = 0.0;
      for (int j = 0; j < 12; j++) {
        final sw = Stopwatch()..start();
        final value = await run();
        sw.stop();
        if (j >= 3) nanos.add(sw.elapsedTicks * 1e9 / sw.frequency / count);
        expect(value.isFinite, isTrue);
        if (j > 0) {
          expect(value, closeTo(checksum, 1e-8 * math.max(1, checksum.abs())));
        }
        checksum = value;
      }
      nanos.sort();
      report[name] = {
        'samples': count,
        'checksum': checksum,
        'ns_per_item_p50': nanos[4],
        'ns_per_item_p90': nanos[8],
        'runs_ns_per_item': nanos,
      };
    }

    for (final item in {'dart_mixed': plan, 'dart_variable': plain}.entries) {
      await batch(item.key, 81920, () async {
        double acc = 0;
        for (int i = 0; i < 20; i++) {
          for (final x in xs) {
            acc += item.value.evaluate(x: x);
          }
        }
        return acc;
      });
    }
    await batch('ffi_mixed_array', 81920, () async {
      double acc = 0;
      for (int i = 0; i < 20; i++) {
        for (final v in await ffi.evaluateArray(mixed, xs)) {
          acc += v!;
        }
      }
      return acc;
    });
    await batch('ffi_scalar', 3500, () async {
      double acc = 0;
      for (int i = 0; i < 3500; i++) {
        acc += (await ffi.evaluate(mixed, i / 1000)).value!;
      }
      return acc;
    });
    const inputs = ['si', 'sin(x)+co', 'ln(2)+sq', 'atan', 'exp', 'ma'];
    await batch('suggestion_prefix', 9000, () async {
      double acc = 0;
      for (int i = 0; i < 9000; i++) {
        final raw = inputs[i % inputs.length];
        acc += ExpressionIntelligence.completionsFor(raw, raw.length).length;
      }
      return acc;
    });
    final prefix = List.filled(128, 'sin(x)+').join();
    await batch('suggestion_long', 900, () async {
      double acc = 0;
      for (int i = 0; i < 900; i++) {
        final raw = prefix + inputs[i % inputs.length];
        acc += ExpressionIntelligence.completionsFor(raw, raw.length).length;
      }
      return acc;
    });
    // ignore: avoid_print
    print('BENCH_JSON ${jsonEncode(report)}');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
