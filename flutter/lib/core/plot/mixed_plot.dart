import 'dart:math' as math;
import 'dart:typed_data';

import '../compute/computation.dart';
import '../compute/expression_intelligence.dart';
import 'marching_squares.dart';
import 'plot_point.dart';
import 'plot_viewport.dart';

enum MixedKind {
  auto,
  function,
  implicit,
  parametric,
  polar,
  point,
  contour,
  direction,
  vector,
}

/// A single layer; its parser never borrows variables from other layers.
class MixedLayer {
  const MixedLayer(this.kind, this.points);
  final MixedKind kind;
  final List<PlotPoint> points;
}

final _pair = RegExp(r'^\((.+)\)$', dotAll: true);
final _vars = RegExp(r'\b(?:t|theta|θ)\b', caseSensitive: false, unicode: true);
final _yVar = RegExp(r'\by\b', caseSensitive: false);
final _equality = RegExp(r'(?<![<>=!])=(?![=])');
const _gap = PlotPoint(double.nan, double.nan);

List<String> _splitPair(String value) {
  var depth = 0;
  for (var i = 0; i < value.length; i++) {
    final char = value[i];
    if (char == '(') depth++;
    if (char == ')') depth--;
    if (char == ',' && depth == 0) {
      return [value.substring(0, i).trim(), value.substring(i + 1).trim()];
    }
  }
  return [value];
}

CompiledExpression _compile(String source) => ExpressionEngine.compile(source);
String _mathTokens(String source) =>
    ExpressionIntelligence.insertImplicitMultiplication(
      source.replaceAll('θ', 'theta'),
    );
CompiledExpression _compileParameter(String source) =>
    _compile(_mathTokens(source).replaceAll(_vars, 'x'));

MixedLayer sampleMixedLayer(
  String source,
  PlotViewport range, {
  MixedKind forced = MixedKind.auto,
  double start = 0,
  double end = 2 * math.pi,
}) {
  final text = ExpressionIntelligence.normalizeUnicode(source.trim());
  if (text.isEmpty) throw const FormatException('Empty expression');
  if (text.length > 2048) throw const FormatException('Expression too long');
  final pairBody = _pair.firstMatch(text)?.group(1);
  final pair = pairBody == null ? const <String>[] : _splitPair(pairBody);
  final equation = text.split(_equality);
  if (equation.length > 2 || equation.any((side) => side.trim().isEmpty)) {
    throw const FormatException('Expected exactly one complete equation');
  }
  final left = equation.first.trim().toLowerCase().replaceAll(
    RegExp(r'\s+'),
    '',
  );
  final right = equation.last.trim();
  final kind = forced != MixedKind.auto
      ? forced
      : text.toLowerCase().startsWith('vector(')
      ? MixedKind.vector
      : text.toLowerCase().startsWith('slope(')
      ? MixedKind.direction
      : pair.length == 2
      ? (pair.any((value) => _vars.hasMatch(_mathTokens(value)))
            ? MixedKind.parametric
            : MixedKind.point)
      : equation.length == 2
      ? switch (left) {
          'r' => MixedKind.polar,
          'z' => MixedKind.contour,
          'y' ||
          'f(x)' when !_yVar.hasMatch(_mathTokens(right)) => MixedKind.function,
          _ => MixedKind.implicit,
        }
      : (_yVar.hasMatch(_mathTokens(text))
            ? MixedKind.implicit
            : MixedKind.function);

  if (kind == MixedKind.vector || kind == MixedKind.direction) {
    final raw =
        RegExp(
          r'^(?:vector|slope)\((.+)\)$',
          caseSensitive: false,
        ).firstMatch(text)?.group(1) ??
        text;
    final terms = _splitPair(raw);
    final directed = kind == MixedKind.direction;
    if (terms.length != (directed ? 1 : 2)) {
      throw const FormatException(
        'Use vector(P(x,y), Q(x,y)) or slope(F(x,y))',
      );
    }
    final fx = directed ? null : _compile(terms.first);
    final fy = _compile(terms.last);
    const grid = 15;
    final arrowSize = math.min(range.xSpan, range.ySpan) / (grid + 1) * .78;
    final points = <PlotPoint>[];
    for (var row = 1; row <= grid; row++) {
      final y = range.yMin + range.ySpan * row / (grid + 1);
      for (var col = 1; col <= grid; col++) {
        final x = range.xMin + range.xSpan * col / (grid + 1);
        final dx = fx?.evaluate(x: x, y: y) ?? 1.0;
        final dy = fy.evaluate(x: x, y: y);
        final mag = math.sqrt(dx * dx + dy * dy);
        if (!mag.isFinite || mag < 1e-14) continue;
        final ux = dx / mag, uy = dy / mag;
        final length = directed ? arrowSize : arrowSize * (mag / (1 + mag));
        final base = PlotPoint(x - ux * length / 2, y - uy * length / 2);
        final end = PlotPoint(x + ux * length / 2, y + uy * length / 2);
        points.addAll([base, end, _gap]);
        if (!directed) {
          final hx = end.x - ux * length * .34;
          final hy = end.y - uy * length * .34;
          final side = length * .19;
          points.addAll([
            PlotPoint(hx - uy * side, hy + ux * side),
            end,
            PlotPoint(hx + uy * side, hy - ux * side),
            _gap,
          ]);
        }
      }
    }
    return MixedLayer(kind, points);
  }
  if (kind == MixedKind.point || kind == MixedKind.parametric) {
    if (pair.length != 2) {
      throw const FormatException('Use a pair: (x, y) or (x(t), y(t))');
    }
    if (kind == MixedKind.point &&
        pair.any(
          (value) =>
              RegExp(r'\b(?:x|y|t|theta)\b').hasMatch(_mathTokens(value)),
        )) {
      throw const FormatException('Point coordinates must be constants');
    }
    final x = _compileParameter(pair[0]);
    final y = _compileParameter(pair[1]);
    if (kind == MixedKind.point) {
      final point = PlotPoint(x.evaluate(), y.evaluate());
      if (!point.isFinite) {
        throw const FormatException('Point coordinates must be finite');
      }
      return MixedLayer(kind, [point]);
    }
    return MixedLayer(
      kind,
      _sample(start, end, (t) => PlotPoint(x.evaluate(x: t), y.evaluate(x: t))),
    );
  }
  if (kind == MixedKind.polar) {
    if (equation.length == 2 && left != 'r') {
      throw const FormatException('Use r = an expression in theta');
    }
    final r = _compileParameter(right);
    return MixedLayer(
      kind,
      _sample(start, end, (t) {
        final radius = r.evaluate(x: t);
        return PlotPoint(radius * math.cos(t), radius * math.sin(t));
      }),
    );
  }
  if (kind == MixedKind.implicit || kind == MixedKind.contour) {
    final f = _compile(
      kind == MixedKind.contour
          ? right
          : equation.length == 2
          ? '(${equation[0]})-(${equation[1]})'
          : text,
    );
    const cells = 84;
    final grid = Float64List(cells * cells);
    var low = double.infinity;
    var high = double.negativeInfinity;
    for (var row = 0; row < cells; row++) {
      final y = range.yMin + row * range.ySpan / (cells - 1);
      for (var col = 0; col < cells; col++) {
        final x = range.xMin + col * range.xSpan / (cells - 1);
        final value = f.evaluate(x: x, y: y);
        grid[row * cells + col] = value;
        if (value.isFinite) {
          low = math.min(low, value);
          high = math.max(high, value);
        }
      }
    }
    final contours = MarchingSquares.extract(
      grid: grid,
      rows: cells,
      columns: cells,
      xMin: range.xMin,
      xMax: range.xMax,
      yMin: range.yMin,
      yMax: range.yMax,
      levels: kind == MixedKind.contour
          ? MarchingSquares.niceLevels(low, high, count: 6)
          : const [0],
    );
    return MixedLayer(kind, [for (final level in contours) ...level.points]);
  }
  if (equation.length == 2 && left != 'y' && left != 'f(x)') {
    throw const FormatException('Use y = an expression in x');
  }
  if (_yVar.hasMatch(_mathTokens(right))) {
    throw const FormatException('Use implicit mode for expressions in x and y');
  }
  final f = _compile(right);
  return MixedLayer(
    kind,
    _sample(range.xMin, range.xMax, (x) => PlotPoint(x, f.evaluate(x: x))),
  );
}

List<PlotPoint> _sample(
  double start,
  double end,
  PlotPoint Function(double) fn,
) {
  if (!start.isFinite ||
      !end.isFinite ||
      start >= end ||
      !(end - start).isFinite) {
    throw const FormatException('Invalid sampling range');
  }
  const count = 1000;
  return List.generate(count + 1, (i) {
    final p = fn(start + (end - start) * i / count);
    return p.isFinite ? p : _gap;
  }, growable: false);
}
