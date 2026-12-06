import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/compute/computation.dart';
import 'package:supercalculator_next_era/core/compute/expression_intelligence.dart';

void main() {
  group('ExpressionIntelligence normalization & implicit multiplication', () {
    test('normalizes full-width Chinese punctuation and Unicode symbols', () {
      expect(
        ExpressionIntelligence.normalize('２×ｓｉｎ（π÷２）＋３²'),
        '2*sin(pi/2)+3^2',
      );
      expect(ExpressionEngine.evaluate('２×ｓｉｎ（π÷２）＋３²'), closeTo(11, 1e-12));
    });

    test('supports implicit multiplication cleanly', () {
      expect(ExpressionEngine.evaluate('2x + 3', x: 4), closeTo(11, 1e-12));
      expect(
        ExpressionEngine.evaluate('2sin(x)', x: math.pi / 2),
        closeTo(2, 1e-12),
      );
      expect(ExpressionEngine.evaluate('(x+1)(x-1)', x: 5), closeTo(24, 1e-12));
    });
  });

  group('Extended high-precision computation engine', () {
    test(
      'supports multi-arg, hyperbolic, special and comparison functions',
      () {
        expect(ExpressionEngine.evaluate('min(5, 2, 8)'), 2);
        expect(ExpressionEngine.evaluate('max(5, 2, 8)'), 8);
        expect(ExpressionEngine.evaluate('clamp(12, 0, 10)'), 10);
        expect(ExpressionEngine.evaluate('hypot(3, 4)'), closeTo(5, 1e-12));
        expect(ExpressionEngine.evaluate('log(8, 2)'), closeTo(3, 1e-12));
        expect(ExpressionEngine.evaluate('log2(16)'), closeTo(4, 1e-12));
        expect(ExpressionEngine.evaluate('cbrt(-8)'), closeTo(-2, 1e-12));
        expect(ExpressionEngine.evaluate('(-8)^(1/3)'), closeTo(-2, 1e-12));
        expect(ExpressionEngine.evaluate('tanh(500)'), closeTo(1, 1e-12));
        expect(ExpressionEngine.evaluate('tanh(-500)'), closeTo(-1, 1e-12));
        expect(ExpressionEngine.evaluate('ncr(10, 3)'), closeTo(120, 1e-12));
        expect(ExpressionEngine.evaluate('gcd(48, 18)'), closeTo(6, 1e-12));
        expect(ExpressionEngine.evaluate('lcm(12, 18)'), closeTo(36, 1e-12));
        expect(ExpressionEngine.evaluate('(x >= 0) * x^2', x: 3), 9);
        expect(ExpressionEngine.evaluate('(x >= 0) * x^2', x: -3), 0);
      },
    );

    test('Richardson-extrapolated derivatives achieve high precision', () {
      expect(DartComputation.derivative('sin(x)', 0), closeTo(1, 1e-11));
      expect(
        DartComputation.derivative('sin(x)', math.pi / 2, second: true),
        closeTo(-1, 1e-8),
      );
    });

    test('HighPrecisionDecimal eliminates IEEE-754 floating-point drift', () {
      expect(HighPrecisionDecimal.tryEvaluateExact('0.1 + 0.2'), '0.3');
      expect(HighPrecisionDecimal.tryEvaluateExact('1.005 * 100'), '100.5');
      expect(HighPrecisionDecimal.tryEvaluateExact('(1.2 + 2.3) / 0.5'), '7');
    });

    test('recognizes exact rational fractions and symbolic multiples', () {
      expect(ExpressionIntelligence.recognizeExactForm(1 / 3), '1/3');
      expect(ExpressionIntelligence.recognizeExactForm(math.pi / 4), 'π/4');
      expect(ExpressionIntelligence.recognizeExactForm(math.sqrt2), '√2');
    });
  });

  group('All-round error diagnostics & smart suggestions', () {
    test('detects missing closing bracket and suggests one-tap fix', () {
      final result = ExpressionIntelligence.analyze('sin(x + 1');
      expect(result.isBalanced, isFalse);
      expect(
        result.suggestions.any((s) => s.fixedExpression == 'sin(x + 1)'),
        isTrue,
      );
    });

    test('detects function typo via Levenshtein distance', () {
      final result = ExpressionIntelligence.analyze('sni(x)');
      expect(
        result.suggestions.any((s) => s.fixedExpression == 'sin(x)'),
        isTrue,
      );
    });

    test('detects y= prefix in function mode and suggests stripping it', () {
      final result = ExpressionIntelligence.analyze('y = x^2 + 1');
      expect(
        result.suggestions.any((s) => s.fixedExpression == 'x^2 + 1'),
        isTrue,
      );
    });
  });
}
