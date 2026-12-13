import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/compute/computation.dart';
import 'package:supercalculator_next_era/core/compute/expression_intelligence.dart';
import 'package:supercalculator_next_era/core/compute/local_assistant.dart';
import 'package:supercalculator_next_era/features/pocket/pocket_session.dart';

TextEditingValue at(String s, [int? c, int? d]) => TextEditingValue(
  text: s,
  selection: TextSelection(
    baseOffset: c ?? s.length,
    extentOffset: d ?? c ?? s.length,
  ),
);
EditorIssue? check(String t, {String mode = 'calculator-deg'}) =>
    LocalAssistant.diagnose(at(t), mode: mode, degrees: true);
void main() {
  group('Local diagnostics with UTF-16 ranges, explicit alternatives, no invented values', () {
    for (final (source, reason, first, edits)
        in <(String, EditReason, int, Set<String>)>[
          ('(2+3]', EditReason.mismatch, 4, {'(2+3)', '[2+3]'}),
          ('(2+3', EditReason.missingClose, 0, {'(2+3)', '2+3'}),
          ('2+3)', EditReason.extraClose, 3, {'2+3', '(2+3)'}),
          (
            'pow(2 3)',
            EditReason.missingComma,
            5,
            {'pow(2,3)', 'pow(2*3)', 'pow(23)'},
          ),
          ('12 34', EditReason.ambiguous, 2, {'12*34', '1234'}),
          ('2+*3', EditReason.operators, 1, {'2+3', '2*3'}),
          ('4//2', EditReason.operators, 1, {'4/2'}),
          ('6.3.1', EditReason.decimal, 3, {'6.31', '6.3*0.1'}),
          ('３×４＋２', EditReason.symbols, 0, {'3*4+2'}),
          ('2E+', EditReason.exponent, 1, {'2', '2*e+'}),
          ('2e-', EditReason.exponent, 1, {'2', '2*e-'}),
          ('sni(90)', EditReason.spelling, 0, {'sin(90)'}),
          ('2+sqtr(16)', EditReason.spelling, 2, {'2+sqrt(16)'}),
          ('sinx', EditReason.spelling, 0, {'sin(x)'}),
          ('cos30', EditReason.spelling, 0, {'cos(30)'}),
          ('clamp(2,3)', EditReason.arity, 0, {'clamp(2,3,)'}),
          ('sin(1,2)', EditReason.arity, 0, {}),
          ('gcd(12,)', EditReason.emptySlot, 7, {'gcd(12,)'}),
          ('y = 3+2', EditReason.assignment, 0, {'3+2'}),
          ('2(3+4)', EditReason.implicit, 1, {'2*(3+4)'}),
          ('tan(90)', EditReason.pole, 0, {}),
          ('sqrt(-1)', EditReason.domain, 0, {}),
          ('1/0', EditReason.zero, 1, {}),
          ('2+', EditReason.missingValue, 1, {'2'}),
          ('|2-7|', EditReason.absolute, 0, {'abs(2-7)'}),
        ]) {
      test(source, () {
        final v = at(source);
        final problem = LocalAssistant.diagnose(
          v,
          mode: 'calculator-deg',
          degrees: true,
        );
        expect(problem?.reason, reason, reason: '$source ${problem?.detail}');
        expect(problem!.start, first);
        expect(problem.end, inInclusiveRange(first, source.length));
        expect(problem.options.length, lessThanOrEqualTo(3));
        expect(
          problem.options.map((v) => v.text),
          containsAll(edits),
          reason: source,
        );
        if (edits.isEmpty) {
          expect(
            problem.options,
            isEmpty,
            reason: 'never fill in a domain or argument',
          );
        }
        for (final result in problem.options) {
          expect(result.selection.isValid, isTrue);
          expect(result.selection.end, lessThanOrEqualTo(result.text.length));
        }
        expect(v.text, source);
      });
    }
    test('negative controls: legal unary signs, variables, inverse, scientific values and pow', () {
      for (final x in [
        '2^-3',
        '-2^2',
        '1E-3',
        '4e+2',
        '2*-3',
        'asin(0.25)',
        'atan2(1,1)',
        'log10(100)',
        'pow(2,3)',
        'npr(3,2)',
        '1.-2',
        '1+-2',
        '2--3',
        '1/1e-7',
        '1.0E+8',
        'hypot(3,4)',
        'ln2',
        'pi',
        'phi',
        '2 % 3',
      ]) {
        final issue = check(x, mode: 'function');
        expect(
          issue?.blocking ?? false,
          isFalse,
          reason: '$x : ${issue?.reason}',
        );
      }
      for (final x in [
        'x',
        'x^2+y',
        't',
        'sin(x)',
        'x(x+1)',
        'pi*(x/3)',
        'sin(x);cos(x)',
      ]) {
        final issue = check(x, mode: 'function');
        expect(
          issue?.blocking ?? false,
          isFalse,
          reason: '$x : ${issue?.reason}',
        );
      }
      for (final x in [
        'fn(2)',
        'abc(2)',
        'projectName(2)',
        'xaxis(2)',
        '中文(1)',
        'custom_func_987(12)',
      ]) {
        final issue = check(x, mode: 'function');
        expect(issue?.reason, isNot(EditReason.spelling), reason: x);
      }
    });
    test('an invalid plot sample alone must not ban a valid curve', () {
      expect(check('1/x', mode: 'function')!.blocking, isFalse);
      expect(check('sqrt(x-1)', mode: 'function')!.blocking, isFalse);
      expect(check('sqrt(-1)', mode: 'calculator-rad')!.blocking, isTrue);
    });
    test('mismatch is not silently canonicalized; no implicit evaluation of typo candidates', () {
      for (final input in [
        '(2+3]',
        '(2＋3】',
        'sqtr(4)',
        '3.4.5',
        '1E+',
        '1 2',
      ]) {
        final d = PocketSession(restore: false)..paste(input);
        expect(d.evaluate(), isNull, reason: '$input => ${d.text}');
        expect(d.answer, isNull);
        d.dispose();
      }
    });
    test('non-destructive repair is one undo including reversed selection', () {
      final d = PocketSession(restore: false)..apply(at('17+sni(90)', 6, 3));
      final old = d.editor.value;
      final choice = check(d.text)!.options
          .firstWhere((x) => x.text == '17+sin(90)');
      d.apply(choice);
      expect(d.display, '18');
      d.key('undo');
      expect(d.editor.value, old);
      d.key('redo');
      expect(d.editor.value, choice);
      d.dispose();
    });
  });
  group('Editing operations and ranked candidates', () {
    test('selected expression is wrapped, slot advance leaves no placeholder characters', () {
      var v = LocalAssistant.call(at('1+2*3', 5, 2), 'pow');
      expect(v.text, '1+pow(2*3,)');
      expect(v.selection.start, 10);
      v = MathEdit.key(v, '4');
      v = MathEdit.key(v, 'next');
      expect(v, at('1+pow(2*3,4)'));
      expect(MathEdit.key(at('42', 0, 2), '('), at('(42)', 3));
      expect(MathEdit.key(at('sqrt()', 5), '⌫'), at('sqrt'));
      expect(MathEdit.key(at('👩'), '⌫'), at(''));
    });
    test('fraction, exponent and decimal edit at a mid-line caret', () {
      var v = MathEdit.key(at('3+', 2), 'ratio');
      expect(v, at('3+()/()', 3));
      v = MathEdit.key(v, '1');
      v = MathEdit.advance(v);
      expect(v, at('3+(1)/()', 7));
      v = MathEdit.key(v, '4');
      expect(PocketEngine.evaluate(v.text).value, 3.25);
      expect(MathEdit.key(at('0.3'), '.'), at('0.3'));
      expect(MathEdit.key(at('12+', 2), 'E'), at('12E+', 3));
      expect(MathEdit.key(at('1E-3'), '.'), at('1E-3'));
      expect(MathEdit.key(at('(2)', 2), ')'), at('(2)'));
    });
    test('cursor prefix replaces the token, not a later operand; next call keeps arguments', () {
      final offers = LocalAssistant.suggest(
        at('1+si(2)+5', 4),
        mode: 'function',
      );
      expect(
        offers.firstWhere((x) => x.function == 'sin').edit,
        at('1+sin(2)+5', 6),
      );
      final chosen = LocalAssistant.suggest(
        at('2+sinus', 5),
        mode: 'function',
      ).firstWhere((x) => x.function == 'sin');
      expect(chosen.edit, at('2+sin()', 6));
      expect(
        LocalAssistant.suggest(
          at('30'),
          mode: 'calculator-deg',
        ).any((x) => x.kind == SuggestionKind.unit && x.edit.text == 'rad(30)'),
        isTrue,
      );
    });
    test('mode, recent items and selected snippets influence suggestions', () {
      final desk = LocalAssistant.suggest(
        at(''),
        mode: 'calculator-deg',
        recent: ['tan', 'ln'],
      );
      expect(desk.any((s) => s.kind == SuggestionKind.variable), isFalse);
      expect(desk.first.kind, SuggestionKind.recent);
      expect(desk.first.function, 'tan');
      expect(LocalAssistant.suggest(at(''), mode: 'polar').first.label, 't');
      expect(
        LocalAssistant.suggest(
          at(''),
          mode: 'implicit',
        ).any((e) => e.label == 'y'),
        isTrue,
      );
      expect(
        LocalAssistant.suggest(
          at('32', 0, 2),
          mode: 'calculator-rad',
        ).any((e) => e.edit.text == '(32)/100'),
        isTrue,
      );
      expect(
        LocalAssistant.suggest(at('1'), mode: 'function').first.kind,
        SuggestionKind.operator,
      );
    });
    test(
      'CJK composing text is neither rewritten, diagnosed nor intercepted',
      () {
        final v = at('3+拼')
            .copyWith(composing: const TextRange(start: 2, end: 3));
        expect(LocalAssistant.diagnose(v), isNull);
        expect(LocalAssistant.suggest(v, mode: 'function'), isEmpty);
        expect(MathEdit.advance(v), v);
        expect(MathEdit.key(v, '2'), v);
        expect(LocalAssistant.call(v, 'sin'), v);
      },
    );
    test('normalize full-width, mixed superscripts and unicode signs', () {
      expect(
        ExpressionIntelligence.normalizeUnicode('０．５×（６−４）÷２'),
        '0.5*(6-4)/2',
      );
      expect(ExpressionIntelligence.normalizeUnicode('２⁻³'), '2^(-3)');
      expect(ExpressionIntelligence.normalizeUnicode('２¹²'), '2^12');
      expect(PocketEngine.evaluate('√９＋３²').value, 12);
    });
    test(
      '2,000 seeded malformed snippets never crash or escape the editor',
      () {
        final rng = math.Random(8248);
        const alphabet = '1234567890()+-*/^.Eefxtsincro\\ ,[]{}/π²×÷＋一';
        for (var i = 0; i < 2000; i++) {
          final n = rng.nextInt(80);
          final input = List.generate(
            n,
            (_) => alphabet[rng.nextInt(alphabet.length)],
          ).join();
          var value = at(input, rng.nextInt(n + 1), rng.nextInt(n + 1));
          final issue = LocalAssistant.diagnose(
            value,
            mode: 'calculator-deg',
            degrees: true,
          );
          if (issue != null) {
            expect(issue.start, inInclusiveRange(0, n));
            expect(issue.end, inInclusiveRange(issue.start, n));
          }
          final list = LocalAssistant.suggest(
            value,
            mode: i.isEven ? 'calculator-rad' : 'function',
          );
          expect(list.length, lessThanOrEqualTo(18));
          for (final v in [...?issue?.options, ...list.map((e) => e.edit)]) {
            if (!v.selection.isValid ||
                v.selection.end > v.text.length ||
                v.text.length > 2048) {
              fail('Bad edit: $v');
            }
          }
          PocketEngine.evaluate(input);
        }
      },
    );
    test(
      'bounded candidates, excessive length and nesting; record local latency',
      () {
        for (final s in [
          'x' * 1000000,
          '${'(' * 135}2${')' * 135}',
          '${'1+' * 450}1',
        ]) {
          final issue = check(s);
          expect(issue?.reason, EditReason.limit, reason: s.length.toString());
          expect(issue!.options, isEmpty);
        }
        expect(
          LocalAssistant.suggest(at('3' * 1000000), mode: 'function'),
          isEmpty,
        );
        final report = <String, Object>{};
        for (final entry in {
          'prefix': 'si',
          'transposition': '2+sqtr(16)',
          'longPrefix': '1+' * 460 + 'at',
          'typical': '2sin(30)+1/3',
          'missing': 'pow(12 3)',
        }.entries) {
          final times = <int>[];
          final input = at(entry.value);
          var hits = 0;
          for (var i = 0; i < 250; i++) {
            final sw = Stopwatch()..start();
            hits += LocalAssistant.suggest(
              input,
              mode: 'calculator-deg',
            ).length;
            if (LocalAssistant.diagnose(
                  input,
                  mode: 'calculator-deg',
                  degrees: true,
                ) !=
                null) {
              hits++;
            }
            sw.stop();
            if (i >= 30) times.add(sw.elapsedMicroseconds);
          }
          times.sort();
          expect(hits, greaterThan(0));
          expect(times[208], lessThan(50000));
          report[entry.key] = {
            'us_p50': times[110],
            'us_p95': times[208],
            'us_max': times.last,
            'samples': times.length,
          };
        }
        // ignore: avoid_print
        print('EDITOR_JSON ${jsonEncode(report)}');
      },
    );
  });
}
