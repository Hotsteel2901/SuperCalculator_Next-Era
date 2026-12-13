import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supercalculator_next_era/core/compute/computation.dart';
import 'package:supercalculator_next_era/features/pocket/pocket_session.dart';
import 'package:supercalculator_next_era/features/pocket/pocket_tools.dart';

TextEditingValue edit(String s, [int? start, int? end]) => TextEditingValue(
  text: s,
  selection: TextSelection(
    baseOffset: start ?? s.length,
    extentOffset: end ?? start ?? s.length,
  ),
);
PocketSession desk() {
  final d = PocketSession(restore: false);
  addTearDown(d.dispose);
  return d;
}

void type(PocketSession d, String keys) {
  for (final k in keys.split(' ')) {
    if (k == '=') {
      d.evaluate();
    } else {
      d.key(k);
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'axis kernels keep coordinate identity and reject non-finite outputs',
    () {
      final plan = ExpressionEngine.compile('x*y+y^2-x*x');
      for (final x in [-5.25, -1.0, 0.0, 1.0, 2.5, 1000.25]) {
        for (final y in [-1.25, 0.0, 1.5, 3.0]) {
          expect(plan.evaluate(x: x, y: y), x * y + y * y - x * x);
        }
      }
      expect(ExpressionEngine.evaluate('1e200*1e200').isNaN, isTrue);
      expect(ExpressionEngine.evaluate('x^2', x: 1e200).isNaN, isTrue);
      expect(ExpressionEngine.evaluate('(x/y)*y', x: 3, y: 0).isNaN, isTrue);
    },
  );
  test('calendar validates leap years, signed offsets and civil range', () {
    expect(CalendarMath.read('2025-02-29'), isNull);
    expect(CalendarMath.read('2024-02-29'), DateTime.utc(2024, 2, 29));
    expect(CalendarMath.read('2024/04/31'), isNull);
    expect(
      CalendarMath.shift(CalendarMath.read('2024-03-01'), -1),
      DateTime.utc(2024, 2, 29),
    );
    expect(CalendarMath.shift(CalendarMath.read('0001/01/01'), -1), isNull);
    expect(CalendarMath.shift(CalendarMath.read('9999-12-31'), 1), isNull);
    expect(
      CalendarMath.shift(CalendarMath.read('2024.2.10'), 99999999),
      isNull,
    );
  });
  test('panel changes collapse to one undo outside, then restore repeat', () {
    final d = desk();
    type(d, '1 + 2 =');
    final finish = d.startPanelEdit();
    d.editor.value = edit('3+');
    d.editor.value = edit('3+5');
    finish();
    finish();
    expect(d.display, '8');
    d.key('undo');
    expect(d.display, '3');
    expect(d.evaluate()!.result, '5');
  });
  group('Shared AST and input contract', () {
    for (final row in <String, double>{
      '-2^2': -4,
      '(-2)^2': 4,
      '2^-3': .125,
      '2^3^2': 512,
      '-2^-2': -.25,
      '-3!': -6,
      '3!^2': 36,
      '(3+2)!': 120,
      '2(3+4)': 14,
      '(2+3)(1+4)': 25,
      '3!2': 12,
      '2pi': math.pi * 2,
      '2sin(pi/2)': 2,
      'cos(0)+2^3/4': 3,
      '(-8)^(1/3)': -2,
      'root(-8,3)': -2,
      'log(8,2)': 3,
      'ln(e)': 1,
      'log(100)': 2,
      '5 mod 2': 1,
      '100/20%': 500,
      '7*10%': .7,
      '3+50%': 3.5,
      'mod(12,5)': 2,
      '0!': 1,
      'ncr(9,3)': 84,
      'npr(6,2)': 30,
      'gcd(81,45)': 9,
      'lcm(12,15)': 60,
      'hypot(3,4)': 5,
      'hypot(3E200,4E200)': 5e200,
      'clamp(12,1,5)': 5,
      'min(2,7,-1)': -1,
      '0.1+0.2': .3,
      '1.3e-2*2E+3': 26,
      '1E3+2E-3': 1000.002,
      '２×（３＋４）': 14,
      '√(81)+３²': 18,
      'ln(exp(1))': 1,
      'log1p(1e-20)': 1e-20,
      'expm1(-1e-20)': -1e-20,
      'sinh(asinh(-3.5))': -3.5,
      'cosh(acosh(3))': 3,
      'tanh(atanh(.5))': .5,
      'atan2(1,-1)': math.pi * .75,
      'abs(-2)+floor(4.8)': 6,
      'sqrt2^2': 2,
      'tau/2': math.pi,
      'phi^2-phi': 1,
      'deg(pi)': 180,
      'rad(180)': math.pi,
    }.entries) {
      test(row.key, () {
        final a = PocketEngine.evaluate(row.key);
        expect(a.ok, isTrue, reason: '${a.problem}');
        expect(
          a.value,
          closeTo(row.value, row.value == 0 ? 1e-14 : row.value.abs() * 1e-12),
        );
      });
    }
    test('exact rational and reusable result survive repeated rounding and huge integer display', () {
      for (final row in {
        '0.1+0.2': '3/10',
        '(1/3)+(1/6)': '1/2',
        '1/7': '1/7',
        '1e-4*2': '1/5000',
        '0.25^-2': '16',
        'sqrt(4/9)': '2/3',
        'cbrt(-8/27)': '-2/3',
        '25!': '15511210043330985984000000',
        '12/(-18)': '-2/3',
        '9007199254740993+1': '9007199254740994',
      }.entries) {
        final a = PocketEngine.evaluate(row.key);
        expect(a.exact?.fraction, row.value, reason: row.key);
        expect(
          PocketEngine.evaluate(a.reusable).exact?.fraction,
          row.value,
          reason: row.key,
        );
      }
      expect(PocketEngine.evaluate('cos(1)').exact, isNull);
      expect(PocketEngine.evaluate('1/3').exact?.terminating, isNull);
      expect(PocketEngine.evaluate('1.25').display(scientific: true), '1.25E0');
      expect(PocketEngine.evaluate('-0').display(), '0');
    });
    test(
      'degree transformations affect circular but not hyperbolic functions',
      () {
        for (final row in {
          'sin(30)': .5,
          'cos(60)': .5,
          'sin(180)': 0,
          'cos(90)': 0,
          'tan(45)': 1,
          'asin(1)': 90,
          'atan(1)': 45,
          'atan2(1,-1)': 135,
          'sinh(1)': 1.1752011936438014,
          'sin(asin(.35))': .35,
        }.entries) {
          expect(
            PocketEngine.evaluate(row.key, degrees: true).value,
            closeTo(row.value, 1e-12),
            reason: row.key,
          );
        }
        expect(
          PocketEngine.evaluate('sin(30)').value,
          closeTo(math.sin(30), 1e-12),
        );
        expect(
          PocketEngine.evaluate('sin(30)', degrees: true).value,
          closeTo(.5, 1e-12),
        );
      },
    );
    for (final row in {
      '': NumberProblem.empty,
      '1/0': NumberProblem.divisionByZero,
      'mod(3,0)': NumberProblem.divisionByZero,
      '0^-2': NumberProblem.divisionByZero,
      'sqrt(-1)': NumberProblem.domain,
      'asin(1.1)': NumberProblem.domain,
      'ln(0)': NumberProblem.domain,
      'log(4,1)': NumberProblem.domain,
      '(-3)!': NumberProblem.domain,
      'tan(90)': NumberProblem.anglePole,
      'cot(180)': NumberProblem.anglePole,
      'csc(180)': NumberProblem.anglePole,
      '1E309': NumberProblem.overflow,
      'exp(1000)': NumberProblem.overflow,
      '171!': NumberProblem.overflow,
      '2E-': NumberProblem.incompleteExponent,
      '1E': NumberProblem.incompleteExponent,
      '2e+': NumberProblem.incompleteExponent,
      'x+1': NumberProblem.variable,
      '1 2': NumberProblem.syntax,
      '2.3.4': NumberProblem.syntax,
      '1+': NumberProblem.syntax,
      'sqrt()': NumberProblem.syntax,
      '9' * 1025: NumberProblem.length,
      '${'(' * 200}1${')' * 200}': NumberProblem.limit,
    }.entries) {
      test(
        'typed failure ${row.value.name}: ${row.key.length > 20 ? 'limit' : row.key}',
        () {
          expect(
            PocketEngine.evaluate(row.key, degrees: true).problem,
            row.value,
          );
        },
      );
    }
    test('1,500 seeded random arithmetic/precedence/rational identities', () {
      final random = math.Random(8023);
      for (var i = 0; i < 1500; i++) {
        final a = random.nextInt(200000) - 100000,
            b = random.nextInt(99) + 1,
            c = random.nextInt(199) - 99;
        final value = PocketEngine.evaluate('($a/$b)+($c)');
        expect(value.ok, isTrue);
        expect(value.value, closeTo(a / b + c, 1e-10));
        final f = value.exact!;
        expect(
          f.numerator * BigInt.from(b),
          BigInt.from(a + c * b) * f.denominator,
        );
        expect(
          PocketEngine.evaluate('$a+$b*($c)').value,
          (a + b * c).toDouble(),
        );
      }
    });
  });
  group('Physical calculator semantics', () {
    for (final row in {
      '2 + 3 = = =': '11',
      '8 / 2 = =': '2',
      '1 0 - 8 = =': '-6',
      '2 + 3 * 4 =': '20',
      '2 0 0 + 1 0 % =': '220',
      '2 0 0 - 1 0 % =': '180',
      '2 0 0 * 1 0 % =': '20',
      '2 0 0 / 1 0 % =': '2000',
      '5 0 % =': '0.5',
      '1 . . 2 + . 3 =': '1.5',
      '2 + 9 CE 3 =': '5',
      '9 ⌫ 3 ± ± =': '3',
      '1 / 3 = * 3 =': '1',
      '7 + 1 2 ± =': '-5',
      '1 E - 3 =': '0.001',
      '2 + 9 √ =': '5',
      '1 + 4 1/x =': '1.25',
      '2 / 4 1/x =': '8',
      '2 ± x² =': '4',
      '2 + 3 = 4': '4',
      '2 + 3 = * 2 =': '10',
      '2 * - 3 =': '-6',
      '2 + * 3 =': '6',
      '( 2 + 3 ) * 4 =': '20',
    }.entries) {
      test(row.key, () {
        final d = desk();
        type(d, row.key);
        expect(d.failure, isNull);
        expect(d.display, row.value, reason: d.text);
      });
    }
    test('mode changes keep the draft; scientific percent divides by 100', () {
      final d = desk()..recall('200+10');
      d.configure(newMode: DeskMode.scientific);
      expect(d.text, '200+10');
      type(d, '% =');
      expect(d.display, '200.1');
      type(d, 'AC 2 + 3 * 4 =');
      expect(d.display, '14');
      d.configure(newMode: DeskMode.standard);
      d.paste('２＋３×４');
      d.evaluate();
      expect(d.display, '14');
    });
    test('memory register, Ans, repeat and failed writes', () {
      final d = desk();
      type(d, '9 MS AC 1 M+ AC 3 M- AC MR');
      expect(d.display, '7');
      type(d, '+ 2 =');
      expect(d.display, '9');
      type(d, 'AC Ans * 2 =');
      expect(d.display, '18');
      type(d, 'AC 1 / 0 M+');
      expect(d.memory, '7');
      expect(d.failure, NumberProblem.divisionByZero);
      type(d, 'AC 3 * MR =');
      expect(d.display, '21');
      d.key('MC');
      expect(d.memory, isNull);
      d.key('MR');
      expect(d.failure, NumberProblem.memoryEmpty);
    });
    test('committed memory/preferences survive a restart; calculator draft does not', () async {
      SharedPreferences.setMockInitialValues({});
      final d = PocketSession()
        ..configure(newMode: DeskMode.scientific, useDegrees: false);
      type(d, '1 / 3 MS');
      await d.persisted;
      d.dispose();
      final restored = PocketSession();
      await Future<void>.delayed(Duration.zero);
      expect(restored.text, isEmpty);
      expect(restored.memory, '(1/3)');
      expect(restored.degrees, isFalse);
      expect(restored.scientific, isTrue);
      restored.key('MC');
      await restored.persisted;
      restored.dispose();
      final last = PocketSession();
      await Future<void>.delayed(Duration.zero);
      expect(last.memory, isNull);
      last.dispose();
    });
    test(
      'corrupt persisted data never executes a variable or invalid value',
      () async {
        SharedPreferences.setMockInitialValues({
          PocketSession.prefsKey: '{"memory":"1/0","degrees":false}',
        });
        final d = PocketSession();
        await Future<void>.delayed(Duration.zero);
        expect(d.memory, isNull);
        d.dispose();
      },
    );
    test('fraction toggle, precise map, undo and redo', () {
      final d = desk();
      type(d, '1 / 3 =');
      d.toggleFormat(asFraction: true);
      expect(d.display, '1/3');
      type(d, '* 3 =');
      expect(d.display, '1');
      d.key('undo');
      expect(d.text, '(1/3)*3');
      d.key('redo');
      expect(d.display, '1');
      d.key('AC');
      d.paste('９' * 1030);
      expect(d.text, isEmpty);
      expect(d.failure, NumberProblem.length);
    });
    test('fixed-width programmer is exact up to 64 bits', () {
      for (final bits in [8, 16, 32, 64]) {
        for (final n in [
          -BigInt.one,
          -(BigInt.one << (bits - 1)),
          BigInt.zero,
          BigInt.one,
          (BigInt.one << (bits - 1)) - BigInt.one,
        ]) {
          for (final base in [2, 8, 10, 16]) {
            expect(
              WordMath.parse(WordMath.render(n, base, bits), base, bits),
              n,
            );
          }
        }
      }
      expect(WordMath.parse('FF', 16, 8), -BigInt.one);
      expect(WordMath.parse('999', 10, 8), isNull);
      expect(WordMath.apply(BigInt.from(127), '<<', 8), BigInt.from(-2));
      expect(
        WordMath.apply(BigInt.from(9), 'XOR', 8, BigInt.from(3)),
        BigInt.from(10),
      );
      expect(WordMath.apply(BigInt.zero, 'NOT', 64), -BigInt.one);
    });
  });
}
