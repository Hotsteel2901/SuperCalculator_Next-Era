import 'dart:math' as math;

import '../../l10n/math_strings.dart';
import '../../core/ui/dial.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/history/history_repository.dart';
import '../../core/plot/plot_point.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class DataAnalysisPage extends ConsumerStatefulWidget {
  const DataAnalysisPage({super.key});

  @override
  ConsumerState<DataAnalysisPage> createState() => _DataAnalysisPageState();
}

class _DataAnalysisPageState extends ConsumerState<DataAnalysisPage> {
  final _data = TextEditingController(text: '0,1\n1,2.1\n2,3.9\n3,6.2\n4,8.1');
  final _degree = TextEditingController(text: '2');
  final _interpolationX = TextEditingController(text: '2.5');
  String _model = 'linear';
  String _interpolationMethod = 'linear';
  List<PlotPoint> _points = const <PlotPoint>[];
  List<PlotPoint> _fit = const <PlotPoint>[];
  List<PlotPoint> _residuals = const <PlotPoint>[];
  int _revision = 0;
  String? _result;
  String? _csvExport;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _data.dispose();
    _degree.dispose();
    _interpolationX.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).dataAnalysis,
      icon: Dial.insights,
      subtitle: AppLocalizations.of(context).uiPasteCsvOrTsvPointsToFit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiDataAndRegression,
            icon: Dial.tableChart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _data,
                  onChanged: (_) => setState(_invalidate),
                  minLines: 5,
                  maxLines: 12,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiXYData,
                    helperText: AppLocalizations.of(context)
                        .uiOnePairPerLineCommaTabOr,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    WorkbenchChoice<String>(
                      initialValue: _model,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiFitModel,
                      ),
                      items:
                          <String>[
                                'linear',
                                'polynomial',
                                'exponential',
                                'power',
                                'logarithmic',
                              ]
                              .map(
                                (value) => WorkbenchOption(
                                  value: value,
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .mathTerm(value),
                                  ),
                                ),
                              )
                              .toList(growable: false),
                      onChanged: (value) => setState(() {
                        _model = value ?? 'linear';
                        _invalidate();
                      }),
                    ),
                    if (_model == 'polynomial')
                      WorkbenchField(
                        controller: _degree,
                        onChanged: (_) => setState(_invalidate),
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context).uiDegree,
                          helperText: '1–12',
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    p.FilledButton.icon(
                      onPressed: _busy ? null : _fitLine,
                      icon: const DialIcon(Dial.autoGraph),
                      label: Text(AppLocalizations.of(context).uiFit),
                    ),
                  ],
                ),
                if (_model == 'exponential' ||
                    _model == 'power' ||
                    _model == 'logarithmic')
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(switch (_model) {
                      'exponential' => nextEraText(
                        context,
                        'Domain: y > 0',
                        '数据要求：y > 0',
                      ),
                      'power' => nextEraText(
                        context,
                        'Domain: x > 0 and y > 0',
                        '数据要求：x > 0、y > 0',
                      ),
                      _ => nextEraText(context, 'Domain: x > 0', '数据要求：x > 0'),
                    }),
                  ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    WorkbenchChoice<String>(
                      initialValue: _interpolationMethod,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiInterpolation,
                      ),
                      items:
                          <String>[
                                'nearest',
                                'linear',
                                'lagrange',
                                'newton',
                                'cubic-spline',
                                'hermite',
                              ]
                              .map(
                                (value) => WorkbenchOption(
                                  value: value,
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .mathTerm(value),
                                  ),
                                ),
                              )
                              .toList(growable: false),
                      onChanged: (value) => setState(() {
                        _interpolationMethod = value ?? 'linear';
                        _invalidate();
                      }),
                    ),
                    WorkbenchField(
                      controller: _interpolationX,
                      onChanged: (_) => setState(_invalidate),
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)
                            .uiXToInterpolate,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _interpolate,
                      icon: const DialIcon(Dial.linearScale),
                      label: Text(AppLocalizations.of(context).uiInterpolate),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ResultCard(
            value:
                _result ?? AppLocalizations.of(context).uiEnterDataToFitAModel,
            error: _error,
          ),
          if (_csvExport != null) ...<Widget>[
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: p.OutlinedButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _csvExport!));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(AppLocalizations.of(context).uiCsvCopied),
                      ),
                    );
                  }
                },
                icon: const DialIcon(Dial.copy),
                label: Text(AppLocalizations.of(context).uiCopyFittedCsv),
              ),
            ),
          ],
          if (_busy) ...<Widget>[
            const SizedBox(height: 12),
            const p.LinearProgressIndicator(),
          ],
          if (_points.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            FeatureCard(
              title: AppLocalizations.of(context).uiObservedAndFittedData,
              icon: Dial.scatterPlot,
              child: ExpandableChart(
                title: AppLocalizations.of(context).uiObservedAndFittedData,
                semanticsLabel: AppLocalizations.of(context)
                    .uiObservedAndFittedDataPreview,
                painter: LineSeriesPainter(
                  series: <List<PlotPoint>>[_points, _fit],
                  scatterSeries: const {0},
                  scheme: Theme.of(context).colorScheme,
                ),
              ),
            ),
          ],
          if (_residuals.isNotEmpty) ...[
            const SizedBox(height: 16),
            FeatureCard(
              title: nextEraText(
                context,
                'Residuals (observed − fitted)',
                '残差（观测值 − 拟合值）',
              ),
              icon: Dial.scatterPlot,
              child: ExpandableChart(
                title: nextEraText(context, 'Residual plot', '残差图'),
                semanticsLabel: nextEraText(
                  context,
                  'Residual scatter plot',
                  '残差散点图',
                ),
                painter: LineSeriesPainter(
                  series: [_residuals],
                  scatterSeries: const {0},
                  scheme: Theme.of(context).colorScheme,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _invalidate() {
    _revision++;
    _busy = false;
    _error = null;
    _result = null;
    _csvExport = null;
    _points = const [];
    _fit = const [];
    _residuals = const [];
  }

  ({List<double> x, List<double> y}) _parsePairs(String text) {
    final xs = <double>[];
    final ys = <double>[];
    final lines = text.split(RegExp(r'\r?\n'));
    for (final entry in lines.asMap().entries) {
      final line = entry.value.trim();
      if (line.isEmpty) continue;
      final cells = line.contains(RegExp(r'[,，;；\t]'))
          ? line.split(RegExp(r'[,，;；\t]')).map((cell) => cell.trim()).toList()
          : line.split(RegExp(r'\s+'));
      if (xs.isEmpty &&
          cells.length == 2 &&
          cells[0].toLowerCase() == 'x' &&
          cells[1].toLowerCase() == 'y') {
        continue;
      }
      final x = cells.length == 2 ? double.tryParse(cells[0]) : null;
      final y = cells.length == 2 ? double.tryParse(cells[1]) : null;
      if (x == null || y == null || !x.isFinite || !y.isFinite) {
        throw FormatException(
          nextEraText(
            context,
            'Line ${entry.key + 1}: expected two finite numbers (x, y).',
            '第 ${entry.key + 1} 行：需要两个有限数值（x, y）。',
          ),
        );
      }
      xs.add(x);
      ys.add(y);
    }
    return (x: xs, y: ys);
  }

  Future<void> _fitLine() async {
    final revision = _revision + 1;
    final model = _model;
    final source = _data.text;
    setState(() {
      _invalidate();
      _busy = true;
    });
    try {
      final pairs = _parsePairs(source);
      final xs = pairs.x;
      final ys = pairs.y;
      final distinct = xs.toSet().length;
      final degree = int.tryParse(_degree.text);
      if (xs.length < 2 || distinct < 2) {
        throw FormatException(
          nextEraText(
            context,
            'Enter at least two distinct x values.',
            '至少输入两个不同的 x 数值。',
          ),
        );
      }
      if (model == 'polynomial' &&
          (degree == null || degree < 1 || degree > 12 || degree >= distinct)) {
        throw FormatException(
          nextEraText(
            context,
            'Degree must be 1–12 and less than the number of distinct x values.',
            '次数必须为 1–12，且小于不同 x 值的数量。',
          ),
        );
      }
      for (var i = 0; i < xs.length; i++) {
        if (((model == 'power' || model == 'logarithmic') && xs[i] <= 0) ||
            ((model == 'power' || model == 'exponential') && ys[i] <= 0)) {
          throw FormatException(
            nextEraText(
              context,
              'Point ${i + 1} is outside the selected model domain.',
              '第 ${i + 1} 个数据点不符合所选模型的定义域。',
            ),
          );
        }
      }
      final backend = ref.read(calcBackendProvider);
      late final double Function(double) predict;
      late final String equation;
      if (model == 'linear') {
        final result = await backend.linearRegression(xs, ys);
        predict = (x) => result.intercept + result.slope * x;
        equation = result.equation;
      } else if (model == 'polynomial') {
        final result = await backend.polynomialRegression(
          xs,
          ys,
          degree: degree!,
        );
        predict = result.evaluate;
        equation = result.equation;
      } else {
        final result = await backend.nonlinearRegression(model, xs, ys);
        final a = result.parameters['a'] ?? double.nan;
        final b = result.parameters['b'] ?? double.nan;
        predict = switch (model) {
          'exponential' => (x) => a * math.exp(b * x),
          'power' => (x) => a * math.pow(x, b).toDouble(),
          _ => (x) => a + b * math.log(x),
        };
        equation =
            '${result.equation} (a=${formatNumber(a)}, b=${formatNumber(b)})';
      }
      if (!mounted || revision != _revision) return;
      final table = StringBuffer('x,observed,fitted,residual\n');
      final points = <PlotPoint>[];
      final residuals = <PlotPoint>[];
      var sse = 0.0;
      var sst = 0.0;
      var mean = 0.0;
      for (final y in ys) {
        mean += y / ys.length;
      }
      for (var i = 0; i < xs.length; i++) {
        final x = xs[i], y = ys[i];
        final fitted = predict(x);
        final error = y - fitted;
        if (!error.isFinite) {
          throw const FormatException('Model prediction is not finite');
        }
        sse += error * error;
        sst += (y - mean) * (y - mean);
        points.add(PlotPoint(x, y));
        residuals.add(PlotPoint(x, error));
        table.writeln('$x,$y,$fitted,$error');
      }
      if (!sse.isFinite || !sst.isFinite || equation.isEmpty) {
        throw FormatException(
          AppLocalizations.of(context).uiTheModelCouldNotBeFitted,
        );
      }
      final low = xs.reduce(math.min);
      final high = xs.reduce(math.max);
      final curve = List.generate(161, (i) {
        final fraction = i / 160;
        final x = low * (1 - fraction) + high * fraction;
        return PlotPoint(x, predict(x));
      }, growable: false);
      final score = sst == 0 ? '—' : formatNumber(1 - sse / sst, precision: 8);
      final text =
          '$equation    R² = $score    RMSE = '
          '${formatNumber(math.sqrt(sse / ys.length), precision: 8)}';
      setState(() {
        _busy = false;
        _csvExport = table.toString().trimRight();
        _points = points;
        _fit = curve;
        _residuals = residuals;
        _result = text;
      });
      recordCalculationHistory(
        ref,
        expression: '$model fit: $source',
        result: text,
        backend: backend.name,
      );
    } on FormatException catch (error) {
      if (mounted && revision == _revision) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    } catch (_) {
      if (mounted && revision == _revision) {
        setState(() {
          _busy = false;
          _error = AppLocalizations.of(context).uiTheModelCouldNotBeFitted;
        });
      }
    }
  }

  Future<void> _interpolate() async {
    late final ({List<double> x, List<double> y}) pairs;
    try {
      pairs = _parsePairs(_data.text);
    } on FormatException catch (error) {
      setState(() {
        _invalidate();
        _error = error.message;
      });
      return;
    }
    final xs = pairs.x;
    final ys = pairs.y;
    final x = parseMathNumber(_interpolationX.text);
    if (xs.length < 2 || x == null || xs.toSet().length != xs.length) {
      if (mounted) {
        setState(
          () =>
              _error = AppLocalizations.of(context)
                  .uiEnterValidPointsAndAnInterpolationX,
        );
      }
      return;
    }
    final revision = _revision + 1;
    setState(() {
      _invalidate();
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final value = await backend.interpolate(_interpolationMethod, xs, ys, x);
      if (!mounted || revision != _revision) {
        return;
      }
      final interpolationText = value == null
          ? null
          : 'f($x) = ${value.toStringAsPrecision(12)}';
      setState(() {
        _busy = false;
        _result = interpolationText;
        _error = value == null
            ? AppLocalizations.of(context).uiInterpolationFailed
            : null;
      });
      if (interpolationText != null) {
        recordCalculationHistory(
          ref,
          expression: '$_interpolationMethod interpolation at x=$x',
          result: interpolationText,
          backend: backend.name,
        );
      }
    } on FormatException catch (error) {
      if (mounted && revision == _revision) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    }
  }
}
