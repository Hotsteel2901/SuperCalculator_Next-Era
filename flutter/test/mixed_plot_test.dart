import 'package:flutter_test/flutter_test.dart';
import 'package:supercalculator_next_era/core/plot/mixed_plot.dart';
import 'package:supercalculator_next_era/core/plot/plot_viewport.dart';

void main() {
  const range = PlotViewport.initial;

  test(
    'classifies explicit, coordinate pairs, parameter curves and polar syntax',
    () {
      final explicit = sampleMixedLayer('y = x^2', range);
      expect(explicit.kind, MixedKind.function);
      expect(explicit.points[500].y, 0);

      final point = sampleMixedLayer('（2，−3）', range);
      expect(point.kind, MixedKind.point);
      expect(point.points.single.x, 2);
      expect(point.points.single.y, -3);

      final curve = sampleMixedLayer('(3cos(t), 2sin(t))', range);
      expect(curve.kind, MixedKind.parametric);
      expect(curve.points[250].y, closeTo(2, 1e-10));

      final polar = sampleMixedLayer('r=2*cos(3θ)', range);
      expect(polar.kind, MixedKind.polar);
      expect(polar.points.first.x, closeTo(2, 1e-10));
    },
  );

  test('samples four conic families and a rotated second degree equation', () {
    for (final source in [
      'x^2 + y^2 = 9',
      'x^2/16 + y^2/4 = 1',
      'x^2/4 - y^2/9 = 1',
      'x^2 = 4*y',
      '3*x^2 + 2*x*y + 3*y^2 = 8',
    ]) {
      final layer = sampleMixedLayer(source, range);
      expect(layer.kind, MixedKind.implicit, reason: source);
      expect(
        layer.points.where((point) => point.isFinite).length,
        greaterThan(80),
        reason: source,
      );
    }
    final circle = sampleMixedLayer('x^2 + y^2 = 9', range);
    for (final p in circle.points.where((p) => p.isFinite)) {
      expect(p.x * p.x + p.y * p.y, closeTo(9, .03));
    }
  });

  test('forced type overrides auto and invalid layers fail separately', () {
    expect(
      sampleMixedLayer('y=x^2', range, forced: MixedKind.implicit).kind,
      MixedKind.implicit,
    );
    for (final bad in ['x==', '(x,2)', 'r=(', 'x=y=1', 'x=']) {
      expect(
        () => sampleMixedLayer(bad, range),
        throwsFormatException,
        reason: bad,
      );
    }
    expect(
      sampleMixedLayer('x=1', range).points.where((p) => p.isFinite),
      isNotEmpty,
    );
  });
}
