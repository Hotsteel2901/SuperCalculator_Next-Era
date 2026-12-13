import 'dart:math' as math;

import 'package:flutter/services.dart';

import 'computation.dart';
import 'expression_intelligence.dart';

/// Editing operations use UTF-16 offsets, matching TextEditingValue and the
/// Android/desktop IMEs. No regex or parsing runs during composition.
abstract final class MathEdit {
  static bool composing(TextEditingValue v) =>
      v.composing.isValid && !v.composing.isCollapsed;
  static TextEditingValue safe(TextEditingValue v) {
    final s = v.selection;
    return !s.isValid || s.end > v.text.length
        ? v.copyWith(selection: TextSelection.collapsed(offset: v.text.length))
        : v;
  }

  static TextEditingValue splice(
    TextEditingValue raw,
    String insert, {
    int? from,
    int? to,
    int? caret,
    int? selectEnd,
  }) {
    if (composing(raw)) return raw;
    final v = safe(raw), s = v.selection;
    final lo = (from ?? s.start).clamp(0, v.text.length);
    final hi = (to ?? s.end).clamp(lo, v.text.length);
    if (v.text.length - hi + lo + insert.length > 2048) return raw;
    final text = v.text.replaceRange(lo, hi, insert);
    final at = (caret ?? (lo + insert.length)).clamp(0, text.length);
    return TextEditingValue(
      text: text,
      selection: TextSelection(
        baseOffset: at,
        extentOffset: (selectEnd ?? at).clamp(0, text.length),
      ),
    );
  }

  static TextEditingValue key(TextEditingValue raw, String key) {
    final v = safe(raw), s = v.selection, t = v.text;
    final left = t.substring(0, s.start);
    if (composing(v)) return v;
    final selected = t.substring(s.start, s.end);
    if (key == '⌫') {
      if (!s.isCollapsed) return splice(v, '');
      if (s.start <= 0) return v;
      final pair =
          s.start < t.length &&
          const {
            '()',
            '[]',
            '{}',
          }.contains(t.substring(s.start - 1, s.start + 1));
      final offset =
          s.start > 1 &&
              t.codeUnitAt(s.start - 1) >= 0xdc00 &&
              t.codeUnitAt(s.start - 1) <= 0xdfff
          ? 2
          : 1;
      return splice(
        v,
        '',
        from: s.start - offset,
        to: s.start + (pair ? 1 : 0),
      );
    }
    if (key == 'next') return advance(v);
    if (key == '(') {
      return splice(v, '($selected)', caret: s.start + 1 + selected.length);
    }
    if ((key == ')' || key == ',') &&
        s.isCollapsed &&
        s.start < t.length &&
        t[s.start] == key) {
      return v.copyWith(
        selection: TextSelection.collapsed(offset: s.start + 1),
      );
    }
    if (key == '/' && !s.isCollapsed) {
      return splice(v, '($selected)/()', caret: s.start + selected.length + 4);
    }
    if (key == 'ratio') {
      if (selected.isNotEmpty) {
        return splice(
          v,
          '($selected)/()',
          caret: s.start + selected.length + 4,
        );
      }
      return splice(v, '()/()', caret: s.start + 1);
    }
    if (key == 'E') {
      if (RegExp(r'(?:^|[^\w.])\d*\.?\d+[eE][+-]?\d*$').hasMatch(left)) {
        return v;
      }
      return splice(v, RegExp(r'\d$').hasMatch(left) ? 'E' : '1E');
    }
    if (key == '.') {
      final current = RegExp(r'[\d.]+(?:[eE][+-]?\d*)?$').firstMatch(left)?[0];
      if (current != null &&
          (current.contains('.') || current.toLowerCase().contains('e'))) {
        return v;
      }
      return splice(v, current == null ? '0.' : '.');
    }
    if (key == '±') {
      if (!s.isCollapsed) return splice(v, '-($selected)');
      final range = lastOperand(left);
      final piece = t.substring(range, s.start);
      return splice(
        v,
        piece.startsWith('-') ? piece.substring(1) : '-$piece',
        from: range,
      );
    }
    return splice(v, key);
  }

  static int lastOperand(String text) {
    var depth = 0;
    for (var i = text.length - 1; i >= 0; i--) {
      final c = text[i];
      if (c == ')') depth++;
      if (c == '(') {
        if (depth == 0) return i + 1;
        depth--;
      }
      if (depth != 0) continue;
      if ('^*/%,+-'.contains(c)) {
        if ((c == '-' || c == '+') &&
            (i == 0 ||
                '+-*/^(,'.contains(text[i - 1]) ||
                (i > 1 &&
                    'eE'.contains(text[i - 1]) &&
                    RegExp(r'\d').hasMatch(text[i - 2])))) {
          continue;
        }
        return i + 1;
      }
    }
    return 0;
  }

  static TextEditingValue advance(TextEditingValue raw) {
    final v = safe(raw), t = v.text;
    if (composing(v)) return v;
    var depth = 0;
    for (var i = v.selection.end; i < t.length; i++) {
      if (t[i] == '(') depth++;
      if (t[i] == ')') {
        if (depth == 0) {
          var next = i + 1;
          if (t.startsWith('/()', next)) next += 2;
          if (next < t.length && t[next] == ',') next++;
          return v.copyWith(selection: TextSelection.collapsed(offset: next));
        }
        depth--;
      }
      if (depth == 0 && t[i] == ',') {
        return v.copyWith(selection: TextSelection.collapsed(offset: i + 1));
      }
    }
    return v.copyWith(selection: TextSelection.collapsed(offset: t.length));
  }
}

enum SuggestionKind {
  variable,
  function,
  constant,
  operator,
  unit,
  recent,
  template,
}

enum EditReason {
  symbols,
  mismatch,
  missingClose,
  extraClose,
  emptySlot,
  missingComma,
  operators,
  decimal,
  exponent,
  spelling,
  arity,
  implicit,
  domain,
  zero,
  pole,
  limit,
  syntax,
  missingValue,
  ambiguous,
  assignment,
  absolute,
}

final class EditOffer {
  const EditOffer(this.label, this.edit, this.kind, {this.function});
  final String label;
  final TextEditingValue edit;
  final SuggestionKind kind;
  final String? function;
}

final class EditorIssue {
  const EditorIssue(
    this.reason,
    this.start,
    this.end,
    this.options, {
    this.blocking = true,
    this.detail = '',
  });
  final EditReason reason;
  final int start, end;
  final List<TextEditingValue> options;
  final bool blocking;
  final String detail;
}

abstract final class LocalAssistant {
  static const _fn = ExpressionIntelligence.knownFunctions;
  static const _constants = ExpressionIntelligence.knownConstants;
  static final _word = RegExp(r'[a-zA-Z_0-9]');
  static final _fnToken = RegExp(r'([A-Za-z_]\w*)\s*\(');
  static final _num = RegExp(r'\d');
  static final _prefixTable = <String, List<String>>{
    for (final function in _fn)
      for (var i = 1; i <= function.length; i++)
        function.substring(0, i): [
          for (final other in _fn)
            if (other.startsWith(function.substring(0, i))) other,
        ],
  };
  static String template(String fn, [int? slots]) {
    final n = slots ?? ExpressionIntelligence.functionArity[fn]?.$1 ?? 1;
    return '$fn(${',' * (n - 1)})';
  }

  static TextEditingValue call(
    TextEditingValue raw,
    String fn, {
    int? from,
    int? to,
    int? slots,
  }) {
    final v = MathEdit.safe(raw), s = v.selection;
    if (MathEdit.composing(v)) return v;
    final lo = from ?? s.start, hi = to ?? s.end;
    if (s.isCollapsed && hi < v.text.length && v.text[hi] == '(') {
      return MathEdit.splice(
        v,
        fn,
        from: lo,
        to: hi,
        caret: lo + fn.length + 1,
      );
    }
    final n = slots ?? ExpressionIntelligence.functionArity[fn]?.$1 ?? 1;
    final middle = s.isCollapsed ? '' : v.text.substring(s.start, s.end);
    final token = '$fn($middle${',' * (n - 1)})';
    final cursor = middle.isEmpty
        ? fn.length + 1
        : n > 1
        ? fn.length + middle.length + 2
        : token.length;
    return MathEdit.splice(v, token, from: lo, to: hi, caret: lo + cursor);
  }

  static List<EditOffer> suggest(
    TextEditingValue raw, {
    required String mode,
    List<String> recent = const [],
  }) {
    final v = MathEdit.safe(raw), t = v.text, s = v.selection;
    if (t.length > 2048 || MathEdit.composing(v)) return const [];
    final list = <EditOffer>[], seen = <String>{};
    void add(
      String label,
      TextEditingValue next,
      SuggestionKind kind, [
      String? fn,
    ]) {
      if (list.length >= 18 || !seen.add(label) || v == next) return;
      list.add(EditOffer(label, next, kind, function: fn));
    }

    var lo = s.start, hi = s.end;
    if (s.isCollapsed) {
      while (lo > 0 && _word.hasMatch(t[lo - 1])) {
        lo--;
      }
      while (lo < s.start && _num.hasMatch(t[lo])) {
        lo++;
      }
      if (lo < s.start) {
        while (hi < t.length && _word.hasMatch(t[hi])) {
          hi++;
        }
      }
    }
    final prefix = s.isCollapsed ? t.substring(lo, s.start).toLowerCase() : '';
    if (prefix.isNotEmpty &&
        !ExpressionIntelligence.knownVariables.contains(prefix)) {
      for (final name in (_prefixTable[prefix] ?? const <String>[]).take(7)) {
        add(
          template(name),
          call(v, name, from: lo, to: hi),
          SuggestionKind.function,
          name,
        );
      }
      for (final name in _constants.where(
        (n) => n.startsWith(prefix) && n != 'inf',
      )) {
        add(
          name,
          MathEdit.splice(v, name, from: lo, to: hi),
          SuggestionKind.constant,
        );
      }
      if (list.isNotEmpty) return list;
    }
    final left = t.substring(0, s.start).trimRight();
    final value =
        s.isCollapsed && left.isNotEmpty && RegExp(r'[\w)!π]$').hasMatch(left);
    if (s.isCollapsed &&
        left.isNotEmpty &&
        s.start < t.length &&
        ',)'.contains(t[s.start])) {
      add('⇥', MathEdit.advance(v), SuggestionKind.template);
    }
    final plot = !mode.startsWith('calculator');
    if (value) {
      for (final op in ['+', '-', '*', '/', '^2', '^', '!']) {
        add(op, MathEdit.key(v, op), SuggestionKind.operator);
      }
    } else {
      if (plot) {
        final x = mode == 'polar' || mode == 'parametric' ? 't' : 'x';
        add(x, MathEdit.key(v, x), SuggestionKind.variable);
        if (const {
          'implicit',
          'surface',
          'contour',
          'direction',
          'vector',
          'field',
        }.contains(mode)) {
          add('y', MathEdit.key(v, 'y'), SuggestionKind.variable);
        }
      }
      for (final name in recent.where(_fn.contains).take(3)) {
        add(template(name), call(v, name), SuggestionKind.recent, name);
      }
      for (final name in [
        'sin',
        'sqrt',
        'cos',
        'ln',
        'log',
        'root',
        'pow',
        'clamp',
      ]) {
        add(template(name), call(v, name), SuggestionKind.function, name);
      }
      for (final name in ['pi', 'e', 'tau', 'phi']) {
        add(name, MathEdit.key(v, name), SuggestionKind.constant);
      }
    }
    for (final unit in [('°→rad', 'rad'), ('rad→°', 'deg')]) {
      final start = value ? MathEdit.lastOperand(left) : s.start;
      final selected = value
          ? v.copyWith(
              selection: TextSelection(
                baseOffset: start,
                extentOffset: s.start,
              ),
            )
          : v;
      add(unit.$1, call(selected, unit.$2), SuggestionKind.unit, unit.$2);
    }
    if (value || !s.isCollapsed) {
      final start = value ? MathEdit.lastOperand(left) : s.start;
      final piece = t.substring(start, s.end);
      for (final pair in [
        ('cm→m', '/100'),
        ('km→m', '*1000'),
        ('h→s', '*3600'),
      ]) {
        add(
          pair.$1,
          MathEdit.splice(v, '($piece)${pair.$2}', from: start),
          SuggestionKind.unit,
        );
      }
    }
    return list;
  }

  /// Optimal string alignment, bounded to small identifiers. Only propose
  /// same-initial and transposed near matches; never overwrite an unknown name.
  static int _distance(String a, String b) {
    if (a.length > 18 || (a.length - b.length).abs() > 2) return 99;
    final rows = List.generate(
      a.length + 1,
      (i) => List.generate(b.length + 1, (j) => i == 0 ? j : i),
    );
    for (var i = 1; i <= a.length; i++) {
      for (var j = 1; j <= b.length; j++) {
        var score = math.min(
          rows[i - 1][j] + 1,
          math.min(
            rows[i][j - 1] + 1,
            rows[i - 1][j - 1] + (a[i - 1] == b[j - 1] ? 0 : 1),
          ),
        );
        if (i > 1 && j > 1 && a[i - 2] == b[j - 1] && a[i - 1] == b[j - 2]) {
          score = math.min(score, rows[i - 2][j - 2] + 1);
        }
        rows[i][j] = score;
      }
    }
    return rows.last.last;
  }

  static EditorIssue? diagnose(
    TextEditingValue raw, {
    String mode = 'function',
    bool degrees = false,
    double sampleX = 0,
  }) {
    final v = MathEdit.safe(raw), t = v.text;
    if (MathEdit.composing(v) || t.trim().isEmpty) return null;
    if (t.length > 2048 ||
        (mode.startsWith('calculator') && t.length > PocketEngine.maxLength)) {
      return EditorIssue(EditReason.limit, 0, t.length, const []);
    }
    TextEditingValue patch(int a, int b, String replace, [int? cursor]) =>
        MathEdit.splice(v, replace, from: a, to: b, caret: cursor);
    EditorIssue issue(
      EditReason reason,
      int a,
      int b,
      List<TextEditingValue> options, {
      bool blocking = true,
      String detail = '',
    }) => EditorIssue(
      reason,
      a,
      b,
      options.where((e) => e != v).take(3).toList(growable: false),
      blocking: blocking,
      detail: detail,
    );
    final stack = <(String, int)>[];
    const pairs = {
      '(': ')',
      '[': ']',
      '{': '}',
      '（': '）',
      '【': '】',
      '［': '］',
      '｛': '｝',
    };
    for (var i = 0; i < t.length; i++) {
      if (pairs.containsKey(t[i])) {
        stack.add((t[i], i));
        if (stack.length > 128) return issue(EditReason.limit, i, i + 1, []);
      }
      if (pairs.containsValue(t[i])) {
        if (stack.isEmpty) {
          return issue(EditReason.extraClose, i, i + 1, [
            patch(i, i + 1, ''),
            patch(0, 0, '('),
          ]);
        }
        final (op, at) = stack.removeLast();
        final wanted = pairs[op]!;
        if (t[i] != wanted) {
          final expected = pairs.keys.firstWhere((e) => pairs[e] == t[i]);
          return issue(EditReason.mismatch, i, i + 1, [
            patch(i, i + 1, wanted),
            patch(at, at + 1, expected),
          ]);
        }
      }
    }
    final abs = RegExp(r'\|([^|]+)\|').firstMatch(t);
    if (abs != null) {
      return issue(EditReason.absolute, abs.start, abs.end, [
        patch(abs.start, abs.end, 'abs(${abs[1]})'),
      ]);
    }
    final normalized = ExpressionIntelligence.normalizeUnicode(t);
    if (t != normalized) {
      var i = 0;
      while (i < t.length && i < normalized.length && t[i] == normalized[i]) {
        i++;
      }
      return issue(EditReason.symbols, i, math.min(t.length, i + 1), [
        patch(0, t.length, normalized),
      ], blocking: false);
    }
    if (stack.isNotEmpty) {
      final rest = stack.reversed.map((p) => pairs[p.$1]).join();
      final at = stack.last.$2;
      return issue(EditReason.missingClose, at, at + 1, [
        patch(t.length, t.length, rest),
        patch(at, at + 1, ''),
      ]);
    }
    final exp = RegExp(r'(\d|\.)[eE](?:[+-](?!\d)|(?=$))').firstMatch(t);
    if (exp != null) {
      final i = exp.start + 1;
      return issue(EditReason.exponent, i, exp.end, [
        patch(i, i + 1, '*e'),
        patch(i, exp.end, ''),
      ], blocking: t[i] == 'E' || exp.end - i > 1);
    }
    final dot = RegExp(r'\d*\.\d*\.').firstMatch(t);
    if (dot != null) {
      final i = dot.end - 1;
      return issue(EditReason.decimal, i, i + 1, [
        patch(i, i + 1, ''),
        patch(i, i + 1, '*0.'),
      ]);
    }
    final percent = mode.startsWith('calculator');
    final dup =
        (percent
                ? RegExp(r'[+\-*/^]\s*([*/^%])')
                : RegExp(r'[+\-*/^%]\s*([*/^%])'))
            .firstMatch(t);
    if (dup != null) {
      final i = dup.start, j = dup.end;
      return issue(EditReason.operators, i, j, [
        patch(i, j, t[i]),
        if (t[i] != t[j - 1]) patch(i, j, t[j - 1]),
      ]);
    }
    final prefix = RegExp(
      r'^\s*(?:y|f\(x\))\s*=(?!=)\s*',
      caseSensitive: false,
    ).firstMatch(t);
    if (prefix != null) {
      return issue(EditReason.assignment, 0, prefix.end, [
        patch(0, prefix.end, ''),
      ]);
    }
    final space = RegExp(r'(\d)\s+(\d)').firstMatch(t);
    if (space != null) {
      final i = space.start + 1, j = space.end - 1;
      final call = t.lastIndexOf('(', i) > t.lastIndexOf(')', i);
      return issue(
        call ? EditReason.missingComma : EditReason.ambiguous,
        i,
        j,
        [if (call) patch(i, j, ','), patch(i, j, '*'), patch(i, j, '')],
      );
    }
    // A bare function followed by a recognised variable or a number is
    // offered as a parenthesized call, never silently rewritten.
    for (final token in RegExp(r'[A-Za-z_]\w*').allMatches(t)) {
      final name = token[0]!.toLowerCase();
      if (_fn.contains(name) || _constants.contains(name) || name.length > 22) {
        continue;
      }
      final fused = RegExp(
        r'^(asin|acos|atan|cosh|tanh|sinh|sqrt|cbrt|sin|cos|tan|abs|exp|ln|log)(x|y|t|theta|pi|\d+)$',
      ).firstMatch(name);
      if (fused != null) {
        return issue(EditReason.spelling, token.start, token.end, [
          patch(token.start, token.end, '${fused[1]}(${fused[2]})'),
        ]);
      }
    }
    final empty = RegExp(r'[(,]\s*[,)]').firstMatch(t);
    if (empty != null) {
      final i = empty.start + 1;
      return issue(EditReason.emptySlot, i, i, [patch(i, i, '', i)]);
    }
    for (final match in _fnToken.allMatches(t).take(40)) {
      final name = match[1]!.toLowerCase();
      if (_constants.contains(name) ||
          ExpressionIntelligence.knownVariables.contains(name)) {
        continue;
      }
      if (!_fn.contains(name)) {
        if (name.length < 3 || name.length > 18) {
          return issue(
            EditReason.syntax,
            match.start,
            match.start + name.length,
            [],
          );
        }
        final ranked = <(int, String)>[];
        for (final fn in _fn) {
          if ((name.length - fn.length).abs() > 2) continue;
          if (name.length == 3 && fn.length == 3) {
            // Three-letter substitutions are very ambiguous. Prefer
            // transpositions or a neighbouring key to arbitrary identifiers.
            final mismatches = [
              for (var i = 0; i < 3; i++)
                if (name[i] != fn[i]) i,
            ];
            if (mismatches.length == 1) {
              final i = mismatches.single;
              const keyboard = {
                'q': 'wa',
                'w': 'qase',
                'e': 'wsdr',
                'r': 'edft',
                't': 'rfgy',
                'y': 'tghu',
                'u': 'yhji',
                'i': 'ujko',
                'o': 'iklp',
                'p': 'ol',
                'a': 'qwsz',
                's': 'awedxz',
                'd': 'serfcx',
                'f': 'drtgvc',
                'g': 'ftyhbv',
                'h': 'gyujnb',
                'j': 'huikmn',
                'k': 'jiolm',
                'l': 'kop',
                'z': 'asx',
                'x': 'zsdc',
                'c': 'xdfv',
                'v': 'cfgb',
                'b': 'vghn',
                'n': 'bhjm',
                'm': 'njk',
              };
              if (!(keyboard[fn[i]]?.contains(name[i]) ?? false)) continue;
            }
          }
          final score = _distance(name, fn);
          if (score == 1 ||
              (score == 2 && name.length >= 6 && fn[0] == name[0])) {
            ranked.add((score, fn));
          }
        }
        ranked.sort(
          (a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2),
        );
        final i = match.start, j = i + name.length;
        return issue(
          ranked.isEmpty ? EditReason.syntax : EditReason.spelling,
          i,
          j,
          [for (final item in ranked.take(3)) patch(i, j, item.$2)],
        );
      }
      final arity = ExpressionIntelligence.functionArity[name] ?? (1, 1);
      var depth = 0, count = 1;
      for (var i = match.end; i < t.length; i++) {
        if (t[i] == '(') {
          depth++;
          continue;
        }
        if (t[i] == ')' && depth == 0) {
          if (count < arity.$1) {
            return issue(EditReason.arity, match.start, i + 1, [
              patch(i, i, ',' * (arity.$1 - count), i + 1),
            ], detail: '$name · ${arity.$1}');
          }
          if (count > arity.$2) {
            return issue(
              EditReason.arity,
              match.start,
              i + 1,
              [],
              detail: '$name · ${arity.$2}',
            );
          }
          break;
        }
        if (t[i] == ')') depth--;
        if (depth == 0 && t[i] == ',') count++;
      }
    }
    final last = RegExp(r'([+\-*/^%,])\s*$').firstMatch(t);
    if (last != null && !(percent && t[last.start] == '%')) {
      return issue(EditReason.missingValue, last.start, last.end, [
        patch(last.start, last.end, ''),
      ]);
    }
    if (mode.startsWith('calculator')) {
      final answer = PocketEngine.evaluate(t, degrees: degrees);
      if (!answer.ok) {
        final a = (answer.offset ?? 0).clamp(0, t.length);
        final problem = answer.problem;
        final op = problem == NumberProblem.divisionByZero
            ? t.lastIndexOf('/')
            : -1;
        final target = _fnToken.firstMatch(t);
        return issue(
          switch (problem) {
            NumberProblem.divisionByZero => EditReason.zero,
            NumberProblem.anglePole => EditReason.pole,
            NumberProblem.overflow ||
            NumberProblem.limit ||
            NumberProblem.length => EditReason.limit,
            NumberProblem.domain => EditReason.domain,
            _ => EditReason.syntax,
          },
          op >= 0 ? op : target?.start ?? a,
          op >= 0 ? t.length : target?.end ?? math.min(t.length, a + 1),
          [],
        );
      }
    } else if (!t.contains(';')) {
      try {
        final value = ExpressionEngine.compile(t).evaluate(x: sampleX);
        if (!value.isFinite) {
          final scope = t.lastIndexOf('/');
          return issue(
            scope < 0 ? EditReason.domain : EditReason.zero,
            math.max(0, scope),
            t.length,
            [],
            blocking: false,
          );
        }
      } on FormatException catch (e) {
        final i = (e.offset ?? 0).clamp(0, t.length);
        return issue(EditReason.syntax, i, math.min(t.length, i + 1), []);
      }
    }
    final implied = ExpressionIntelligence.insertImplicitMultiplication(t);
    if (!t.contains(';') &&
        implied != t.replaceAll(RegExp(r'\s+'), '') &&
        implied.contains('*') &&
        implied.split('*').length > t.split('*').length) {
      final position = RegExp(r'[\d)!](?=[a-zA-Z(])').firstMatch(t)?.end ?? 0;
      return issue(EditReason.implicit, position, position, [
        patch(0, t.length, implied),
      ], blocking: false);
    }
    return null;
  }
}
