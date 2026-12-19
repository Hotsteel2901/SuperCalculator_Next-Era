import 'dart:math' as math;

import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/compute/calculation_models.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/plot/plot_point.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

enum _Chart { counts, density, category, pie, cumulative, all }

class StatisticsPage extends ConsumerStatefulWidget {
  const StatisticsPage({super.key});

  @override
  ConsumerState<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends ConsumerState<StatisticsPage> {
  final _data = TextEditingController(text: '1, 2, 2, 3, 4, 5, 8, 13');
  CalcStatistics? _statistics;
  List<double> _values = <double>[];
  String? _error;
  bool _busy = false;
  int _revision = 0;
  _Chart _chart = _Chart.counts;
  int _requestedBins = 0;

  @override
  void dispose() {
    _data.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statistics = _statistics;
    return FeaturePageFrame(
      title: AppLocalizations.of(context).statistics,
      icon: Dial.barChart,
      subtitle: AppLocalizations.of(context)
          .uiDescriptiveStatisticsQuartilesAndSampleVarianceAre,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiDataSet,
            icon: Dial.dataArray,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _data,
                  onChanged: (_) => setState(() {
                    _revision++;
                    _busy = false;
                    _statistics = null;
                    _values = const [];
                    _error = null;
                  }),
                  minLines: 3,
                  maxLines: 8,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).assistNumeric,
                    helperText: AppLocalizations.of(context)
                        .uiSeparateValuesWithCommasSpacesOrNew,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                p.FilledButton.icon(
                  onPressed: _busy ? null : _calculate,
                  icon: const DialIcon(Dial.calculate),
                  label: Text(
                    AppLocalizations.of(context).uiCalculateStatistics,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_busy) const p.LinearProgressIndicator(),
          if (_error != null) ...<Widget>[
            ResultCard(value: '', error: _error),
            const SizedBox(height: 16),
          ],
          if (statistics != null) ...<Widget>[
            FeatureCard(child: _table(context, statistics)),
            const SizedBox(height: 16),
            _charts(context),
          ],
        ],
      ),
    );
  }

  String _chartLabel(BuildContext context, _Chart chart) => switch (chart) {
    _Chart.counts => nextEraText(context, 'Count histogram', '频数直方图'),
    _Chart.density => nextEraText(context, 'Density histogram', '频率密度直方图'),
    _Chart.category => nextEraText(context, 'Frequency bar chart', '频数条形图'),
    _Chart.pie => nextEraText(context, 'Pie chart', '扇形图'),
    _Chart.cumulative => nextEraText(context, 'Cumulative frequency', '累计频率图'),
    _Chart.all => nextEraText(context, 'Show all charts', '全部显示'),
  };

  Widget _charts(BuildContext context) {
    final groups = _makeBins(_values, _requestedBins);
    final categories = <double, int>{};
    for (final value in _values) {
      categories.update(value, (count) => count + 1, ifAbsent: () => 1);
    }
    final sorted = categories.entries.toList()
      ..sort(
        (a, b) => b.value.compareTo(a.value) == 0
            ? a.key.compareTo(b.key)
            : b.value.compareTo(a.value),
      );
    const limit = 9;
    final labels = <String>[
      for (final entry in sorted.take(limit)) _format(entry.key),
    ];
    final counts = <double>[
      for (final entry in sorted.take(limit)) entry.value.toDouble(),
    ];
    if (sorted.length > limit) {
      labels.add(nextEraText(context, 'Other', '其他'));
      counts.add(
        sorted.skip(limit).fold(0.0, (sum, entry) => sum + entry.value),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    final colors = [
      scheme.primary,
      scheme.tertiary,
      scheme.secondary,
      scheme.error,
      scheme.primaryFixedDim,
      scheme.tertiaryFixedDim,
    ];
    return FeatureCard(
      title: nextEraText(context, 'Distribution gallery', '统计图表'),
      icon: Dial.stackedBarChart,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FormRow(
            children: [
              WorkbenchChoice<_Chart>(
                initialValue: _chart,
                decoration: InputDecoration(
                  labelText: nextEraText(context, 'Chart type', '图表类型'),
                ),
                items: [
                  for (final chart in _Chart.values)
                    WorkbenchOption(
                      value: chart,
                      child: Text(_chartLabel(context, chart)),
                    ),
                ],
                onChanged: (chart) {
                  if (chart != null) setState(() => _chart = chart);
                },
              ),
              if (_chart == _Chart.counts ||
                  _chart == _Chart.density ||
                  _chart == _Chart.all)
                WorkbenchChoice<int>(
                  initialValue: _requestedBins,
                  decoration: InputDecoration(
                    labelText: nextEraText(context, 'Equal-width bins', '等宽分组'),
                  ),
                  items: [
                    WorkbenchOption(
                      value: 0,
                      child: Text(nextEraText(context, 'Automatic', '自动')),
                    ),
                    for (final n in [5, 8, 12, 20])
                      WorkbenchOption(value: n, child: Text('$n')),
                  ],
                  onChanged: (bins) {
                    if (bins != null) setState(() => _requestedBins = bins);
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          for (final chart
              in (_chart == _Chart.all
                  ? _Chart.values.where((value) => value != _Chart.all)
                  : [_chart])) ...[
            Text(
              _chartLabel(context, chart),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (chart == _Chart.counts || chart == _Chart.density)
              _distribution(context, chart, groups, colors)
            else if (chart == _Chart.cumulative)
              _cumulative(context, sorted)
            else
              _categories(context, chart, labels, counts, colors),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _distribution(
    BuildContext context,
    _Chart chart,
    _Bins bins,
    List<Color> colors,
  ) {
    if (!bins.width.isFinite || bins.width <= 0) {
      return Text(
        nextEraText(
          context,
          'The data span exceeds histogram precision.',
          '数值跨度超出直方图精度。',
        ),
      );
    }
    final density = chart == _Chart.density;
    final values = bins.counts
        .map(
          (count) => density
              ? (count / _values.length) / bins.width
              : count.toDouble(),
        )
        .toList();
    if (values.any((v) => !v.isFinite)) {
      return Text(
        nextEraText(context, 'Density exceeds numeric precision.', '密度超出数值精度。'),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          nextEraText(
            context,
            density
                ? 'Area represents relative frequency.'
                : 'Height represents the number of observations.',
            density ? '面积表示相对频率。' : '高度表示观测次数。',
          ),
        ),
        ExpandableChart(
          title: _chartLabel(context, chart),
          semanticsLabel: _chartLabel(context, chart),
          painter: _DistributionPainter(
            values,
            colors: colors,
            outline: Theme.of(context).colorScheme.outline,
            continuous: true,
          ),
        ),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            for (var i = 0; i < values.length; i++)
              Text(
                '[${_format(bins.minimum + i * bins.width)}, '
                '${_format(bins.minimum + (i + 1) * bins.width)}${i + 1 == values.length ? ']' : ')'}: ${_format(values[i])}',
              ),
          ],
        ),
      ],
    );
  }

  Widget _categories(
    BuildContext context,
    _Chart chart,
    List<String> labels,
    List<double> values,
    List<Color> colors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExpandableChart(
          title: _chartLabel(context, chart),
          semanticsLabel: _chartLabel(context, chart),
          painter: _DistributionPainter(
            values,
            colors: colors,
            outline: Theme.of(context).colorScheme.outline,
            pie: chart == _Chart.pie,
          ),
        ),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            for (var i = 0; i < labels.length; i++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    color: colors[i % colors.length],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${labels[i]}: ${values[i].round()} (${(100 * values[i] / _values.length).toStringAsFixed(1)}%)',
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }

  Widget _cumulative(
    BuildContext context,
    List<MapEntry<double, int>> entries,
  ) {
    final ascending = entries.toList()..sort((a, b) => a.key.compareTo(b.key));
    final points = <PlotPoint>[];
    var sum = 0;
    for (final entry in ascending) {
      points.add(PlotPoint(entry.key, sum / _values.length));
      sum += entry.value;
      points.add(PlotPoint(entry.key, sum / _values.length));
    }
    return ExpandableChart(
      title: _chartLabel(context, _Chart.cumulative),
      semanticsLabel: _chartLabel(context, _Chart.cumulative),
      painter: LineSeriesPainter(
        series: [points],
        scheme: Theme.of(context).colorScheme,
      ),
    );
  }

  Widget _table(BuildContext context, CalcStatistics statistics) {
    final values = <List<String>>[
      <String>[AppLocalizations.of(context).uiCount, '${statistics.count}'],
      <String>[AppLocalizations.of(context).pocketSum, _format(statistics.sum)],
      <String>[
        AppLocalizations.of(context).pocketMean,
        _format(statistics.mean),
      ],
      <String>[
        AppLocalizations.of(context).pocketMedian,
        _format(statistics.median),
      ],
      <String>[
        AppLocalizations.of(context).uiMinimumMaximum,
        '${_format(statistics.minimum)} / ${_format(statistics.maximum)}',
      ],
      <String>[AppLocalizations.of(context).uiRange, _format(statistics.range)],
      <String>[
        AppLocalizations.of(context).uiVariance,
        _format(statistics.variance),
      ],
      <String>[
        AppLocalizations.of(context).uiStdDeviation,
        _format(statistics.standardDeviation),
      ],
      <String>[
        AppLocalizations.of(context).uiQ1Q3Iqr,
        '${_format(statistics.q1)} / ${_format(statistics.q3)} / ${_format(statistics.iqr)}',
      ],
      <String>[
        AppLocalizations.of(context).uiMode,
        statistics.mode == null ? '—' : _format(statistics.mode!),
      ],
    ];
    return DataTable(
      columns: <DataColumn>[
        DataColumn(label: Text(AppLocalizations.of(context).uiMetric)),
        DataColumn(label: Text(AppLocalizations.of(context).uiValue)),
      ],
      rows: values
          .map(
            (row) => DataRow(
              cells: <DataCell>[DataCell(Text(row[0])), DataCell(Text(row[1]))],
            ),
          )
          .toList(growable: false),
    );
  }

  String _format(double value) => value.toStringAsPrecision(10);

  Future<void> _calculate() async {
    final inputs = _data.text
        .split(RegExp(r'[,，;；\s]+'))
        .where((item) => item.trim().isNotEmpty)
        .toList();
    final parsed = inputs.map(double.tryParse).toList();
    final invalid = parsed.indexWhere(
      (value) => value == null || !value.isFinite,
    );
    final values = parsed.whereType<double>().toList(growable: false);
    if (values.isEmpty || invalid >= 0) {
      setState(() {
        _error = invalid >= 0
            ? nextEraText(
                context,
                'Invalid value #${invalid + 1}: ${inputs[invalid]}',
                '第 ${invalid + 1} 项不是有限数值：${inputs[invalid]}',
              )
            : AppLocalizations.of(context).uiNoValidNumbersWereFound;
        _statistics = null;
        _values = <double>[];
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final revision = ++_revision;
    final CalcStatistics result;
    try {
      result = await ref.read(calcBackendProvider).statistics(values);
    } catch (_) {
      if (!mounted || revision != _revision) return;
      setState(() {
        _busy = false;
        _error = nextEraText(
          context,
          'Statistics could not be calculated for these values.',
          '无法计算这组数值的统计量。',
        );
      });
      return;
    }
    if (!mounted || revision != _revision) return;
    setState(() {
      _busy = false;
      _statistics = result;
      _values = values;
    });
    recordCalculationHistory(
      ref,
      expression: 'statistics: ${_data.text}',
      result:
          'mean = ${result.mean.toStringAsPrecision(12)}, '
          'median = ${result.median.toStringAsPrecision(12)}, '
          'sd = ${result.standardDeviation.toStringAsPrecision(12)}',
      backend: ref.read(calcBackendProvider).name,
    );
  }
}

class _Bins {
  const _Bins(this.minimum, this.width, this.counts);
  final double minimum;
  final double width;
  final List<int> counts;
}

_Bins _makeBins(List<double> values, int requested) {
  final low = values.reduce(math.min);
  final high = values.reduce(math.max);
  if (low == high) {
    final width = math.max(1.0, low.abs() * 1e-12);
    return _Bins(low - width / 2, width, [values.length]);
  }
  final count = requested == 0
      ? math.sqrt(values.length).ceil().clamp(1, 20)
      : requested;
  final width = (high - low) / count;
  final bins = List<int>.filled(count, 0);
  if (width > 0 && width.isFinite) {
    for (final value in values) {
      final index = ((value - low) / width).floor().clamp(0, count - 1);
      bins[index]++;
    }
  }
  return _Bins(low, width, bins);
}

class _DistributionPainter extends CustomPainter {
  _DistributionPainter(
    this.values, {
    required this.colors,
    required this.outline,
    this.pie = false,
    this.continuous = false,
  });
  final List<double> values;
  final List<Color> colors;
  final Color outline;
  final bool pie;
  final bool continuous;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty || size.width < 20 || size.height < 20) return;
    final paint = Paint()..isAntiAlias = true;
    if (pie) {
      final rect = Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: math.min(size.width, size.height) * .45,
      );
      final total = values.fold(0.0, (a, b) => a + b);
      if (!(total > 0)) return;
      var start = -math.pi / 2;
      for (var i = 0; i < values.length; i++) {
        final sweep = 2 * math.pi * values[i] / total;
        canvas.drawArc(
          rect,
          start,
          sweep,
          true,
          paint..color = colors[i % colors.length],
        );
        start += sweep;
      }
      return;
    }
    final box = Offset.zero & size;
    final plot = box.deflate(12);
    final peak = values.reduce(math.max);
    if (!(peak > 0)) return;
    final width = plot.width / values.length;
    for (var i = 0; i < values.length; i++) {
      final gap = continuous ? .7 : math.min(6.0, width * .14);
      final height = values[i] / peak * plot.height;
      canvas.drawRect(
        Rect.fromLTWH(
          plot.left + i * width + gap,
          plot.bottom - height,
          width - 2 * gap,
          height,
        ),
        paint..color = colors[continuous ? 0 : i % colors.length],
      );
    }
    canvas.drawLine(plot.bottomLeft, plot.bottomRight, paint..color = outline);
  }

  @override
  bool shouldRepaint(covariant _DistributionPainter old) =>
      old.values != values ||
      old.colors != colors ||
      old.pie != pie ||
      old.continuous != continuous ||
      old.outline != outline;
}
