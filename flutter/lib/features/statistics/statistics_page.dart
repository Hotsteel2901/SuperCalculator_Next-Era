import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/compute/calculation_models.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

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
            FeatureCard(
              title: AppLocalizations.of(context).uiHistogram,
              icon: Dial.stackedBarChart,
              child: _histogram(context),
            ),
          ],
        ],
      ),
    );
  }

  Widget _histogram(BuildContext context) {
    if (_values.isEmpty) return const SizedBox.shrink();
    final minimum = _values.reduce((a, b) => a < b ? a : b);
    final maximum = _values.reduce((a, b) => a > b ? a : b);
    final binCount = _values.length < 8 ? _values.length : 8;
    final width = maximum == minimum ? 1.0 : (maximum - minimum) / binCount;
    final counts = List<int>.filled(binCount, 0);
    for (final value in _values) {
      final rawIndex = width == 0 ? 0 : ((value - minimum) / width).floor();
      final index = rawIndex.clamp(0, binCount - 1).toInt();
      counts[index]++;
    }
    final peak = counts.reduce((a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List<Widget>.generate(binCount, (index) {
        final start = minimum + width * index;
        final end = index == binCount - 1 ? maximum : start + width;
        final label = maximum == minimum
            ? _format(minimum)
            : '${_format(start)} – ${_format(end)}';
        return Semantics(
          label: AppLocalizations.of(context)
              .histogramCount(label, counts[index]),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: <Widget>[
                SizedBox(width: 124, child: Text(label)),
                Expanded(
                  child: p.LinearProgressIndicator(
                    value: peak == 0 ? 0 : counts[index] / peak,
                    minHeight: 18,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(width: 28, child: Text('${counts[index]}')),
              ],
            ),
          ),
        );
      }),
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
    final values = _data.text
        .split(RegExp(r'[,;\s]+'))
        .where((item) => item.trim().isNotEmpty)
        .map(double.tryParse)
        .whereType<double>()
        .toList(growable: false);
    if (values.isEmpty) {
      setState(() {
        _error = AppLocalizations.of(context).uiNoValidNumbersWereFound;
        _statistics = null;
        _values = <double>[];
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await ref.read(calcBackendProvider).statistics(values);
    if (!mounted) {
      return;
    }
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
