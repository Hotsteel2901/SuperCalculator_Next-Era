import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/compute/computation.dart';
import '../../core/compute/expression_intelligence.dart';
import '../../core/compute/local_assistant.dart';

final pocketSessionProvider = Provider<PocketSession>((ref) {
  final desk = PocketSession();
  ref.onDispose(desk.dispose);
  return desk;
});

enum DeskMode { standard, scientific }

typedef DeskEntry = ({String expression, String result, String backend});
typedef _Snapshot = ({
  TextEditingValue edit,
  NumberAnswer? answer,
  String? repeat,
  String? line,
});

/// One session per app container. A mode switch never serializes a rounded
/// display value into the editor. Only memory and display preferences persist;
/// the draft stays in memory, and the existing history privacy switch applies.
class PocketSession extends ChangeNotifier {
  PocketSession({bool restore = true}) : _persist = restore {
    editor.addListener(_watch);
    if (restore) unawaited(_restore());
  }
  static const prefsKey = 'supercalculator.dial.v8';
  final bool _persist;
  final editor = TextEditingController();
  final _undo = <_Snapshot>[], _redo = <_Snapshot>[];
  bool _disposed = false, _updating = false, _touched = false;
  String? _repeat;
  String? line;
  NumberAnswer? answer;
  NumberProblem? failure;
  String? memory;
  String? last;
  DeskMode mode = DeskMode.standard;
  bool degrees = true, scientificDisplay = false, fraction = false;
  bool get canUndo => _undo.isNotEmpty;
  bool get canRedo => _redo.isNotEmpty;
  bool get scientific => mode == DeskMode.scientific;
  String get text => editor.text;
  String get expressionMode => degrees ? 'calculator-deg' : 'calculator-rad';
  NumberAnswer get preview =>
      answer ?? PocketEngine.evaluate(text, degrees: degrees);
  String get display {
    if (failure != null) return '—';
    final n = preview;
    if (!n.ok) return text.isEmpty ? '0' : '…';
    if (fraction && n.exact != null) return n.exact!.fraction;
    return n.display(scientific: scientificDisplay);
  }

  _Snapshot get _snapshot =>
      (edit: editor.value, answer: answer, repeat: _repeat, line: line);
  void _watch() {
    if (_updating || _disposed) return;
    if (answer != null && editor.text != answer!.reusable) {
      _repeat = null;
      answer = null;
      line = null;
    }
    failure = null;
    notifyListeners();
  }

  Future<void> _restore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_disposed || _touched) return;
      final data = prefs.getString(prefsKey);
      if (data == null || data.length > 1800) return;
      final decoded = jsonDecode(data);
      if (decoded is! Map) return;
      final m = decoded['memory'];
      if (m is String && m.length <= 512) {
        final checked = PocketEngine.evaluate(m);
        if (checked.ok) memory = checked.reusable;
      }
      degrees = decoded['degrees'] != false;
      mode = decoded['scientific'] == true
          ? DeskMode.scientific
          : DeskMode.standard;
      notifyListeners();
    } on Object {
      // A missing store must not disable offline calculation.
    }
  }

  Future<void> _saveQueue = Future.value();
  void _save() {
    if (!_persist) return;
    _touched = true;
    final json = jsonEncode({
      'memory': memory,
      'degrees': degrees,
      'scientific': scientific,
    });
    _saveQueue = _saveQueue
        .then((_) async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(prefsKey, json);
        })
        .catchError((Object _) {});
  }

  @visibleForTesting
  Future<void> get persisted => _saveQueue;
  void configure({DeskMode? newMode, bool? useDegrees}) {
    if (newMode != null) mode = newMode;
    if (useDegrees != null && degrees != useDegrees) {
      degrees = useDegrees;
      if (line != null) {
        final original = line!;
        _replace(_atEnd(original));
      }
    }
    _repeat = null;
    failure = null;
    _save();
    notifyListeners();
  }

  void toggleFormat({bool asFraction = false}) {
    if (asFraction) {
      fraction = !fraction;
      scientificDisplay = false;
    } else {
      scientificDisplay = !scientificDisplay;
      fraction = false;
    }
    notifyListeners();
  }

  static TextEditingValue _atEnd(String s) => TextEditingValue(
    text: s,
    selection: TextSelection.collapsed(offset: s.length),
  );

  /// The panel provides per-keystroke undo. Collapse its changes to one
  /// undo on the parent keypad, without losing repeat, line or exact answer.
  VoidCallback startPanelEdit() {
    final start = _snapshot;
    var open = true;
    return () {
      if (!open || _disposed) return;
      open = false;
      if (text == start.edit.text) return;
      _undo.add(start);
      if (_undo.length > 64) _undo.removeAt(0);
      _redo.clear();
      notifyListeners();
    };
  }

  void _replace(
    TextEditingValue v, {
    bool track = true,
    NumberAnswer? result,
    String? repeat,
    String? expression,
  }) {
    if (v.text.length > PocketEngine.maxLength) {
      _fail(NumberProblem.length);
      return;
    }
    if (track && v.text != text) {
      _undo.add(_snapshot);
      if (_undo.length > 64) _undo.removeAt(0);
      _redo.clear();
    }
    _updating = true;
    editor.value = v;
    _updating = false;
    answer = result;
    _repeat = repeat;
    line = expression;
    failure = null;
    notifyListeners();
  }

  void _fail(NumberProblem code) {
    failure = code;
    notifyListeners();
  }

  void _travel(List<_Snapshot> from, List<_Snapshot> to) {
    if (from.isEmpty) return;
    to.add(_snapshot);
    final v = from.removeLast();
    _replace(
      v.edit,
      track: false,
      result: v.answer,
      repeat: v.repeat,
      expression: v.line,
    );
  }

  void recall(String source, {bool? angle}) {
    if (angle != null) {
      degrees = angle;
      _save();
    }
    _replace(_atEnd(source));
  }

  void paste(String raw) {
    if (raw.length > PocketEngine.maxLength) {
      _fail(NumberProblem.length);
      return;
    }
    if (MathEdit.composing(editor.value)) return;
    final canonical = ExpressionIntelligence.normalizePaste(raw.trim());
    // Parenthesis repairs, decimal choices and guessed numerals are *not*
    // performed on paste. They remain visible, reversible suggestions.
    final base = answer == null ? editor.value : TextEditingValue.empty;
    _replace(MathEdit.splice(base, canonical));
  }

  void apply(TextEditingValue value) {
    if (!MathEdit.composing(editor.value)) _replace(value);
  }

  void _store(String action) {
    if (action == 'MC') {
      memory = null;
      failure = null;
      _save();
      notifyListeners();
      return;
    }
    if (action == 'MR') {
      if (memory == null) {
        _fail(NumberProblem.memoryEmpty);
        return;
      }
      final base = answer != null
          ? TextEditingValue.empty
          : MathEdit.safe(editor.value);
      final piece = memory!;
      final from = MathEdit.lastOperand(
        base.text.substring(0, base.selection.start),
      );
      _replace(
        MathEdit.splice(
          base,
          piece.startsWith('-') ? '($piece)' : piece,
          from: base.selection.isCollapsed ? from : null,
        ),
      );
      return;
    }
    final n = preview;
    if (!n.ok) {
      _fail(n.problem!);
      return;
    }
    var next = n;
    if (action != 'MS') {
      next = PocketEngine.evaluate(
        '(${memory ?? '0'})${action == 'M+' ? '+' : '-'}(${n.reusable})',
      );
      if (!next.ok) {
        _fail(next.problem!);
        return;
      }
    }
    memory = next.reusable;
    failure = null;
    _save();
    notifyListeners();
  }

  /// Finds a binary operator at the current parenthesis level, not a sign in
  /// scientific notation. Used only for keypad semantics, never for parsing.
  static int _op(String s) {
    var depth = 0;
    for (var i = s.length - 1; i > 0; i--) {
      final c = s[i];
      if (c == ')') depth++;
      if (c == '(') {
        if (depth == 0) return -1;
        depth--;
      }
      if (depth != 0 || !'+-*/'.contains(c)) continue;
      if ('+-'.contains(c) &&
          ('+-*/^(,'.contains(s[i - 1]) ||
              ('eE'.contains(s[i - 1]) &&
                  i > 1 &&
                  RegExp(r'\d').hasMatch(s[i - 2])))) {
        continue;
      }
      return i;
    }
    return -1;
  }

  DeskEntry? evaluate() {
    if (MathEdit.composing(editor.value)) return null;
    var input = text.trim();
    if (input.isEmpty) return null;
    if (answer != null) {
      if (_repeat == null) return null;
      input = '(${answer!.reusable})$_repeat';
    }
    final n = PocketEngine.evaluate(input, degrees: degrees);
    if (!n.ok) {
      _fail(n.problem!);
      return null;
    }
    String? repeat;
    final pos = _op(input);
    if (!scientific && pos > 0) {
      final rhs = PocketEngine.evaluate(
        input.substring(pos + 1),
        degrees: degrees,
      );
      if (rhs.ok) repeat = '${input[pos]}(${rhs.reusable})';
    }
    last = n.reusable;
    _replace(_atEnd(n.reusable), result: n, repeat: repeat, expression: input);
    return (
      expression: input,
      result: n.display(),
      backend:
          'Dial · ${scientific ? 'SCI' : 'STD'} · ${degrees ? 'DEG' : 'RAD'}',
    );
  }

  void key(String k) {
    if (MathEdit.composing(editor.value)) return;
    if (k == 'undo') {
      _travel(_undo, _redo);
      return;
    }
    if (k == 'redo') {
      _travel(_redo, _undo);
      return;
    }
    if (const {'MS', 'MC', 'MR', 'M+', 'M-'}.contains(k)) {
      _store(k);
      return;
    }
    if (k == 'AC') {
      _replace(_atEnd(''));
      return;
    }
    var v = MathEdit.safe(editor.value);
    final atEnd = v.selection.isCollapsed && v.selection.end == text.length;
    final binary = const {'+', '-', '*', '/'}.contains(k);
    if (k == 'CE') {
      final start = MathEdit.lastOperand(text.substring(0, v.selection.start));
      _replace(
        MathEdit.splice(v, '', from: v.selection.isCollapsed ? start : null),
      );
      return;
    }
    if (k == 'Ans') {
      if (last == null) {
        _fail(NumberProblem.empty);
        return;
      }
      _replace(
        MathEdit.splice(answer != null ? TextEditingValue.empty : v, '($last)'),
      );
      return;
    }
    if (k == '%') {
      if (scientific) {
        _replace(MathEdit.key(v, '%'));
        return;
      }
      final pos = atEnd ? _op(text) : -1;
      final lo = pos >= 0
          ? pos + 1
          : v.selection.isCollapsed
          ? 0
          : v.selection.start;
      final operand = text.substring(lo, v.selection.end);
      if (operand.isEmpty) return;
      final base = pos >= 0 && '+-'.contains(text[pos])
          ? '(${text.substring(0, pos)})*'
          : '';
      final pct = PocketEngine.evaluate(
        '$base($operand)/100',
        degrees: degrees,
      );
      if (!pct.ok) {
        _fail(pct.problem!);
        return;
      }
      _replace(MathEdit.splice(v, pct.reusable, from: lo));
      return;
    }
    if (const {
      'x²',
      'x³',
      '1/x',
      '√',
      '∛',
      'abs',
      'x!',
      '10ˣ',
      'eˣ',
    }.contains(k)) {
      final start = v.selection.isCollapsed
          ? MathEdit.lastOperand(text.substring(0, v.selection.start))
          : v.selection.start;
      final part = text.substring(start, v.selection.end);
      final applied = switch (k) {
        'x²' => '($part)^2',
        'x³' => '($part)^3',
        '1/x' => '(1/($part))',
        '√' => 'sqrt($part)',
        '∛' => 'cbrt($part)',
        'x!' => '($part)!',
        '10ˣ' => '10^($part)',
        'eˣ' => 'exp($part)',
        _ => 'abs($part)',
      };
      _replace(
        MathEdit.splice(
          v,
          applied,
          from: start,
          caret: part.isEmpty ? start + applied.lastIndexOf('(') + 1 : null,
        ),
      );
      return;
    }
    if (ExpressionIntelligence.knownFunctions.contains(k)) {
      if (answer != null) {
        v = v.copyWith(
          selection: TextSelection(baseOffset: 0, extentOffset: text.length),
        );
      }
      _replace(LocalAssistant.call(v, k));
      return;
    }
    if (answer != null && RegExp(r'^(?:[0-9.]|pi|e|tau|phi|\()$').hasMatch(k)) {
      v = TextEditingValue.empty;
    }
    if (binary && atEnd && text.isNotEmpty) {
      if (RegExp(r'[+\-*/]$').hasMatch(text) &&
          !RegExp(r'[eE][+\-]$').hasMatch(text)) {
        if (k == '-' && '*/'.contains(text[text.length - 1])) {
          _replace(MathEdit.key(v, k));
          return;
        }
        _replace(MathEdit.splice(v, k, from: text.length - 1));
        return;
      }
      if (!scientific &&
          _op(text) > 0 &&
          answer == null &&
          '('.allMatches(text).length == ')'.allMatches(text).length) {
        final result = preview;
        if (result.ok) {
          _replace(_atEnd('${result.reusable}$k'));
          return;
        }
      }
    }
    if (k == '^' && answer != null && text.startsWith('-')) {
      _replace(_atEnd('($text)^'));
      return;
    }
    final next = MathEdit.key(v, k);
    if (next != v) _replace(next);
  }

  @override
  void dispose() {
    _disposed = true;
    editor.removeListener(_watch);
    editor.dispose();
    super.dispose();
  }
}
