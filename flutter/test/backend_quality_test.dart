import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/backend/calc_backend_io.dart';
import 'package:supercalculator_next_era/core/compute/computation.dart';

void main() {
  test('arithmetic precedence and malformed expression boundaries', () {
    expect(ExpressionEngine.evaluate('-2^2'), -4);
    expect(ExpressionEngine.evaluate('2^-3^2'), 1 / 512);
    expect(ExpressionEngine.evaluate('2^3^2'), 512);
    expect(ExpressionEngine.evaluate('3!^2'), 36);
    expect(ExpressionEngine.evaluate('10 MOD 3'), 1);
    expect(() => ExpressionEngine.compile('1 2'), throwsFormatException);
    expect(() => ExpressionEngine.compile('1..2'), throwsFormatException);
    expect(() => ExpressionEngine.compile('sin(1,2)'), throwsFormatException);
    expect(
      () => ExpressionEngine.compile(List.filled(2049, '1').join()),
      throwsFormatException,
    );
    expect(ExpressionEngine.evaluate('(1/0)^0').isNaN, isTrue);
  });

  test('custom functions normalize, share bodies and reject cycles', () {
    expect(
      ExpressionEngine.compileWithFunctions('2F(3)+g(2)', {
        'f': 'x^2',
        'g': 'f(x)+1',
      }).evaluate(),
      23,
    );
    expect(
      () => ExpressionEngine.compileWithFunctions('f(1)', {
        'f': 'g(x)',
        'g': 'f(x)',
      }),
      throwsFormatException,
    );
  });

  test('nonconvergent or invalid numerical problems report failure', () {
    expect(
      DartComputation.solve('x^2-2', guess: 0, minimum: -2, maximum: 2)?.abs(),
      closeTo(math.sqrt(2), 1e-8),
    );
    expect(
      DartComputation.solve(
        'x^2-2',
        guess: 1,
        minimum: 0,
        maximum: 2,
        maxIterations: 1,
      ),
      isNull,
    );
    expect(
      DartComputation.solve('1/(x-0.1)', guess: 0, minimum: -1, maximum: 1),
      isNull,
    );
    expect(DartComputation.integrate('x^2', 1, 0), closeTo(-1 / 3, 1e-8));
    expect(DartComputation.integrate('x', 0, 1, tolerance: double.nan), isNull);
    expect(DartComputation.derivative('x', 1e20, step: 1), isNull);
    expect(
      DartComputation.nthDerivative('x^3', 1, 3, step: .01),
      closeTo(6, 1e-8),
    );
    final matrix = DartComputation.parseSparseMatrix(2, 2, '0,0,1;1,1,1');
    expect(DartComputation.conjugateGradient(matrix, [0, 0]), [0, 0]);
  });

  test('distribution normalization, point mass and wide quantiles', () {
    expect(
      DartComputation.distributionPdf('chi2', 4, {'df': 4}),
      closeTo(math.exp(-2), 1e-12),
    );
    expect(DartComputation.distributionPdf('poisson', 0, {'lambda': 0}), 1);
    expect(DartComputation.distributionPdf('poisson', 1, {'lambda': 0}), 0);
    expect(DartComputation.distributionCdf('poisson', 5, {'lambda': 0}), 1);
    expect(
      DartComputation.distributionCdf('poisson', 2, {'lambda': 1}),
      closeTo(2.5 / math.e, 1e-10),
    );
    expect(
      DartComputation.distributionPpf('normal', .5, {'mu': 100, 'sigma': 2}),
      closeTo(100, 1e-6),
    );
    expect(
      DartComputation.distributionPpf('chi2', .5, {'df': 100}),
      greaterThan(90),
    );
    expect(
      DartComputation.distributionPpf('normal', .5, {'sigma': -1}),
      isNull,
    );
    expect(
      DartComputation.loanPayment(
        principal: 1200,
        annualRate: 1e-18,
        periods: 12,
      ),
      closeTo(100, 1e-10),
    );
  });

  test(
    'native worker and extended Dart expressions agree with the public API',
    () async {
      final backend = FfiCalcBackend.open();
      addTearDown(backend.dispose);
      // Check scalar ABI, vector ABI, and Dart on the same deterministic
      // grid; these expressions are in the native function intersection.
      final rng = math.Random(0xD1A1);
      final samples = List.generate(193, (_) => rng.nextDouble() * 8 - 4);
      for (final expression in [
        '-2^2+x',
        '(-2)^2+x',
        '2^-3^2*x',
        '2^3^2-x',
        '3!^2+x',
        '2(x+1)',
        '(x+2)(x-2)',
        'x^2-3*x+2',
        '1e-2*x',
        'cos(x/2)+sin(x)',
        'sqrt(x^2+3)',
        'ln(x^2+1)',
        'sin(pi/6)+x*ln(2)+2^5+cos(0)',
        'sqrt(x^2+1)/(1+x*x)',
      ]) {
        final dartPlan = ExpressionEngine.compile(expression);
        final vector = await backend.evaluateArray(expression, samples);
        expect(vector, hasLength(samples.length));
        for (final (i, x) in samples.indexed) {
          final expected = dartPlan.evaluate(x: x);
          expect(
            vector[i],
            closeTo(expected, 1e-10),
            reason: '$expression @ $x',
          );
          if (i % 32 == 0) {
            expect(
              (await backend.evaluate(expression, x)).value,
              closeTo(expected, 1e-10),
              reason: 'scalar $expression @ $x',
            );
          }
        }
      }
      for (final expression in ['1/0', 'sqrt(-1)', 'ln(0)', '1e300^4']) {
        expect(
          (await backend.evaluate(expression, 0)).value,
          isNull,
          reason: expression,
        );
        expect(await backend.evaluateArray(expression, [0, 1, 2]), [
          null,
          null,
          null,
        ], reason: expression);
      }

      expect(
        (await backend.evaluate('２×π', 0)).value,
        closeTo(2 * math.pi, 1e-12),
      );
      expect((await backend.evaluate('log(8,2)', 0)).value, closeTo(3, 1e-12));
      expect(await backend.evaluateArray('x^(1/3)', [-8, 0, 8]), [
        closeTo(-2, 1e-12),
        0,
        closeTo(2, 1e-12),
      ]);
      final values = await backend.evaluateArray(
        'x^2',
        List<double>.generate(2048, (index) => index.toDouble()),
      );
      expect(values.last, 2047 * 2047);
      expect(
        (await backend.integrate('x^2', 1, 0)).value,
        closeTo(-1 / 3, 1e-8),
      );
      expect(
        (await backend.solve('x^2-2', guess: 1)).value,
        closeTo(math.sqrt(2), 1e-8),
      );
      expect(
        (await backend.solveOde(
          'y',
          x0: 0,
          y0: 1,
          xEnd: 1,
          steps: 100,
        )).ys.last,
        closeTo(math.e, 1e-5),
      );
    },
    skip: Platform.environment['SUPERCALC_TEST_NATIVE'] != '1',
  );
}
