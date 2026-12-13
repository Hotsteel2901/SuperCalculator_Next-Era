import '../../l10n/math_strings.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/compute/computation.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/flight.dart';
import '../../core/ui/dial.dart';
import '../../l10n/generated/app_localizations.dart';

/// Fixed width, signed words even on JavaScript. Non-decimal input accepts
/// unsigned bit patterns; decimal input is always a signed value.
abstract final class WordMath {
  static BigInt? parse(String text, int base, int bits) {
    final raw = text.trim();
    if (raw.isEmpty ||
        raw.length > 66 ||
        ![2, 8, 10, 16].contains(base) ||
        ![8, 16, 32, 64].contains(bits)) {
      return null;
    }
    final n = BigInt.tryParse(raw, radix: base);
    if (n == null ||
        n < -(BigInt.one << (bits - 1)) ||
        n >= (BigInt.one << (base == 10 ? bits - 1 : bits))) {
      return null;
    }
    return n.toSigned(bits);
  }

  static String render(BigInt n, int base, int bits) =>
      (base == 10 ? n.toSigned(bits) : n.toUnsigned(bits))
          .toRadixString(base)
          .toUpperCase();
  static BigInt apply(BigInt a, String op, int bits, [BigInt? b]) =>
      (switch (op) {
        'NOT' => ~a,
        '<<' => a << 1,
        '>>' => a >> 1,
        'AND' => a & b!,
        'OR' => a | b!,
        'XOR' => a ^ b!,
        _ => throw ArgumentError.value(op),
      }).toSigned(bits);
}

/// Civil days in UTC. DateTime's permissive overflow normalization is not
/// accepted as a repair for impossible user input such as 2025-02-29.
abstract final class CalendarMath {
  static final _date = RegExp(r'^(\d{1,4})[-/.](\d{1,2})[-/.](\d{1,2})$');
  static DateTime? read(String text) {
    if (text.length > 16) return null;
    final m = _date.firstMatch(text.trim());
    if (m == null) return null;
    final y = int.parse(m[1]!),
        month = int.parse(m[2]!),
        day = int.parse(m[3]!);
    if (y < 1 || month < 1 || month > 12 || day < 1 || day > 31) return null;
    final value = DateTime.utc(y, month, day);
    return value.month == month ? value : null;
  }

  static DateTime? shift(DateTime? d, int? n) {
    if (d == null || n == null || n.abs() > 3652058) return null;
    final r = d.add(Duration(days: n));
    return r.year >= 1 && r.year <= 9999 ? r : null;
  }
}

class PocketTools extends StatefulWidget {
  const PocketTools({super.key, required this.onUse});
  final ValueChanged<String> onUse;
  @override
  State<PocketTools> createState() => _PocketToolsState();
}

class _PocketToolsState extends State<PocketTools> {
  int _tab = 0, _base = 10, _bits = 32;
  final _a = TextEditingController(),
      _b = TextEditingController(),
      _data = TextEditingController();
  final _from = TextEditingController(text: _iso(DateTime.now())),
      _to = TextEditingController(),
      _offset = TextEditingController();
  AppLocalizations get l => AppLocalizations.of(context);
  ColorScheme get s => Theme.of(context).colorScheme;
  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    _data.dispose();
    _from.dispose();
    _to.dispose();
    _offset.dispose();
    super.dispose();
  }

  Widget _group(List<Widget> children) =>
      Wrap(spacing: 6, runSpacing: 6, children: children);
  Widget _choice(
    String text,
    VoidCallback? press, {
    bool selected = false,
    String? hint,
  }) => Semantics(
    selected: selected,
    child: WorkbenchChip(
      tooltip: hint,
      backgroundColor: selected ? s.primaryContainer : null,
      label: Text(
        text,
        style: TextStyle(
          color: press == null
              ? s.outline
              : selected
              ? s.onPrimaryContainer
              : s.onSurface,
        ),
      ),
      onPressed: press,
    ),
  );
  Widget _input(TextEditingController c, String hint, {required String id}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: p.TextField(
          key: ValueKey(id),
          controller: c,
          autocorrect: false,
          decoration: p.InputDecoration(hintText: hint),
          onChanged: (_) => setState(() {}),
        ),
      );
  Widget _result(String label, String value, {String? result}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      onTap: () => widget.onUse(result ?? value),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                Text(value, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
          DialIcon(Dial.keyboardReturn, semanticLabel: l.pocketUse),
        ],
      ),
    ),
  );
  Widget _programmer() {
    final a = WordMath.parse(_a.text, _base, _bits),
        b = WordMath.parse(_b.text, _base, _bits);
    final bases = {
      2: l.pocketBase2,
      8: l.pocketBase8,
      10: l.pocketBase10,
      16: l.pocketBase16,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.pocketBitHint),
        const SizedBox(height: 10),
        _group([
          for (final n in bases.keys)
            _choice(
              bases[n]!,
              () => setState(() {
                if (a != null) _a.text = WordMath.render(a, n, _bits);
                if (b != null) _b.text = WordMath.render(b, n, _bits);
                _base = n;
              }),
              selected: n == _base,
              hint: bases[n],
            ),
        ]),
        const SizedBox(height: 8),
        _group([
          Text(l.pocketWord),
          for (final n in [8, 16, 32, 64])
            _choice(
              '$n',
              () => setState(() => _bits = n),
              selected: n == _bits,
            ),
        ]),
        _input(_a, 'A · ${l.pocketNumber}', id: 'word-a'),
        _input(_b, l.pocketSecond, id: 'word-b'),
        if (a == null && _a.text.isNotEmpty || b == null && _b.text.isNotEmpty)
          Text(l.issueIntegerRequired, style: TextStyle(color: s.error)),
        _group([
          for (final op in ['NOT', '<<', '>>', 'AND', 'OR', 'XOR'])
            _choice(
              op,
              a == null || b == null && const {'AND', 'OR', 'XOR'}.contains(op)
                  ? null
                  : () {
                      setState(
                        () => _a.text = WordMath.render(
                          WordMath.apply(a, op, _bits, b),
                          _base,
                          _bits,
                        ),
                      );
                    },
              hint: switch (op) {
                'NOT' => l.pocketNot,
                '<<' => l.pocketShiftLeft,
                '>>' => l.pocketShiftRight,
                _ => l.mathTerm(op),
              },
            ),
        ]),
        if (a != null)
          for (final item in bases.entries)
            _result(
              item.value,
              WordMath.render(a, item.key, _bits),
              result: a.toString(),
            ),
      ],
    );
  }

  Widget _statistics() {
    final raw = _data.text.trim();
    final entries = raw.length > 8192
        ? <String>[]
        : raw.split(RegExp(r'[\s,，;；]+'));
    final numbers = entries
        .map((t) => double.tryParse(t) ?? double.nan)
        .toList();
    final valid = numbers.isNotEmpty && numbers.every((v) => v.isFinite);
    final d = DartComputation.statistics(valid ? numbers : const <double>[]);
    final rows = <String, num>{
      l.pocketCount: d.count,
      l.pocketSum: d.sum,
      l.pocketMean: d.mean,
      l.pocketMedian: d.median,
      l.pocketMin: d.minimum,
      l.pocketMax: d.maximum,
      l.pocketStd: d.count == 0
          ? 0
          : math.sqrt(d.variance * (d.count - 1) / d.count),
      if (d.count >= 2) l.pocketSampleStd: d.standardDeviation,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _input(_data, l.pocketData, id: 'stat-data'),
        if (!valid && raw.isNotEmpty)
          Text(
            raw.length > 8192 ? l.issueLength : l.pocketData,
            style: TextStyle(color: s.error),
          ),
        if (valid)
          for (final row in rows.entries)
            if (row.value.isFinite)
              _result(row.key, row.value.toString())
            else
              Text('${row.key}: ${l.issueOverflow}'),
      ],
    );
  }

  static String _iso(DateTime d) => d.toIso8601String().split('T').first;

  Widget _dates() {
    final a = CalendarMath.read(_from.text), b = CalendarMath.read(_to.text);
    final days = a == null || b == null ? null : b.difference(a).inDays.abs();
    final delta = _offset.text.trim().length > 9
        ? null
        : int.tryParse(_offset.text.trim(), radix: 10);
    final shifted = CalendarMath.shift(a, delta);
    Widget field(int i, TextEditingController c, DateTime? value) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.pocketDateLabel(i)),
        _input(c, 'YYYY-MM-DD', id: 'date-$i'),
        if (value == null && c.text.isNotEmpty)
          Text(l.calendarInvalid, style: TextStyle(color: s.error)),
        _group([
          _choice(
            l.calendarToday,
            () => setState(() => c.text = _iso(DateTime.now())),
          ),
          for (final n in [-1, 1])
            _choice(
              n == -1 ? l.calendarPrevious : l.calendarNext,
              CalendarMath.shift(value, n) == null
                  ? null
                  : () => setState(
                      () => c.text = _iso(CalendarMath.shift(value, n)!),
                    ),
            ),
        ]),
        const SizedBox(height: 12),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        field(1, _from, a),
        field(2, _to, b),
        if (days != null)
          _result(l.pocketDate, l.pocketDays(days), result: '$days'),
        const SizedBox(height: 10),
        Text(l.calendarAdd, style: Theme.of(context).textTheme.titleMedium),
        _input(_offset, l.calendarShift, id: 'date-offset'),
        if (shifted != null)
          _group([
            _choice(
              l.calendarUse(_iso(shifted)),
              () => setState(() => _to.text = _iso(shifted)),
            ),
          ])
        else if (_offset.text.isNotEmpty && a != null)
          Text(l.calendarInvalid, style: TextStyle(color: s.error)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [l.pocketRadix, l.pocketSummary, l.pocketDate, l.pocketKeys];
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 30),
      children: [
        _group([
          for (final (i, t) in tabs.indexed)
            _choice(t, () => setState(() => _tab = i), selected: _tab == i),
        ]),
        const SizedBox(height: 15),
        switch (_tab) {
          0 => _programmer(),
          1 => _statistics(),
          2 => _dates(),
          _ => Text('${l.pocketKeysDetail}\n\n${l.pocketRule}'),
        },
        const SizedBox(height: 16),
        ModuleLink(
          path: '/tools',
          child: AppCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const DialIcon(Dial.straighten),
                const SizedBox(width: 10),
                Expanded(child: Text(l.pocketConvert)),
                const DialIcon(Dial.chevronRight),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
