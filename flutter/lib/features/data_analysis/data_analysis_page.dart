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
                      onChanged: (value) =>
                          setState(() => _model = value ?? 'linear'),
                    ),
                    WorkbenchField(
                      controller: _degree,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiDegree,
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
                      onChanged: (value) => setState(
                        () => _interpolationMethod = value ?? 'linear',
                      ),
                    ),
                    WorkbenchField(
                      controller: _interpolationX,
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
                  scheme: Theme.of(context).colorScheme,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _fitLine() async {
    final xs = <double>[];
    final ys = <double>[];
    for (final line in _data.text.split(RegExp(r'[\r\n]+'))) {
      final cells = line.trim().split(RegExp(r'[,;\t ]+'));
      if (cells.length < 2) {
        continue;
      }
      final x = double.tryParse(cells[0]);
      final y = double.tryParse(cells[1]);
      if (x != null && y != null && x.isFinite && y.isFinite) {
        xs.add(x);
        ys.add(y);
      }
    }
    if (xs.length < 2) {
      setState(() {
        _error = AppLocalizations.of(context)
            .uiAtLeastTwoValidPointsAreRequired;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
      _csvExport = null;
      _points = const <PlotPoint>[];
      _fit = const <PlotPoint>[];
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final points = xs
          .asMap()
          .entries
          .map((entry) => PlotPoint(entry.value, ys[entry.key]))
          .toList(growable: false);
      List<double> fitXs;
      List<double> fitYs;
      double rSquared;
      String equation;
      if (_model == 'linear') {
        final regression = await backend.linearRegression(xs, ys);
        fitXs = regression.xs;
        fitYs = regression.ys;
        rSquared = regression.rSquared;
        equation = regression.equation;
      } else if (_model == 'polynomial') {
        final regression = await backend.polynomialRegression(
          xs,
          ys,
          degree: (int.tryParse(_degree.text) ?? 2).clamp(1, 12).toInt(),
        );
        fitXs = regression.xs;
        fitYs = regression.ys;
        rSquared = regression.rSquared;
        equation = regression.equation;
      } else {
        final regression = await backend.nonlinearRegression(_model, xs, ys);
        fitXs = regression.xs;
        fitYs = regression.ys;
        rSquared = regression.rSquared;
        equation = regression.equation;
      }
      final fittedCsv = StringBuffer('x,observed,fitted\n');
      for (var index = 0; index < xs.length; index++) {
        final fitted = _interpolateFitted(xs[index], fitXs, fitYs);
        fittedCsv
          ..write(xs[index].toStringAsPrecision(12))
          ..write(',')
          ..write(ys[index].toStringAsPrecision(12))
          ..write(',')
          ..writeln(fitted?.toStringAsPrecision(12) ?? '');
      }
      if (!mounted) {
        return;
      }
      final fittedText = rSquared.isFinite
          ? '$equation    R² = ${rSquared.toStringAsPrecision(8)}'
          : null;
      setState(() {
        _busy = false;
        _csvExport = fittedCsv.toString().trimRight();
        _points = points;
        _fit = fitXs
            .asMap()
            .entries
            .map((entry) => PlotPoint(entry.value, fitYs[entry.key]))
            .toList(growable: false);
        _result = fittedText;
        _error = rSquared.isFinite
            ? null
            : AppLocalizations.of(context).uiTheModelCouldNotBeFitted;
      });
      if (fittedText != null) {
        recordCalculationHistory(
          ref,
          expression: '$_model fit: ${_data.text}',
          result: fittedText,
          backend: backend.name,
        );
      }
    } on FormatException catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = AppLocalizations.of(context).uiTheModelCouldNotBeFitted;
        });
      }
    }
  }

  double? _interpolateFitted(double x, List<double> fitXs, List<double> fitYs) {
    if (fitXs.isEmpty || fitXs.length != fitYs.length || !x.isFinite) {
      return null;
    }
    if (fitXs.length == 1) return fitYs.first;
    if (x <= fitXs.first) return fitYs.first;
    if (x >= fitXs.last) return fitYs.last;
    for (var index = 1; index < fitXs.length; index++) {
      if (x <= fitXs[index]) {
        final leftX = fitXs[index - 1];
        final rightX = fitXs[index];
        final width = rightX - leftX;
        if (width == 0) return fitYs[index];
        final fraction = (x - leftX) / width;
        return fitYs[index - 1] + fraction * (fitYs[index] - fitYs[index - 1]);
      }
    }
    return fitYs.last;
  }

  Future<void> _interpolate() async {
    final xs = <double>[];
    final ys = <double>[];
    for (final line in _data.text.split(RegExp(r'[\r\n]+'))) {
      final cells = line.trim().split(RegExp(r'[,;\t ]+'));
      if (cells.length < 2) {
        continue;
      }
      final x = double.tryParse(cells[0]);
      final y = double.tryParse(cells[1]);
      if (x != null && y != null && x.isFinite && y.isFinite) {
        xs.add(x);
        ys.add(y);
      }
    }
    final x = double.tryParse(_interpolationX.text);
    if (xs.length < 2 || x == null) {
      if (mounted) {
        setState(
          () =>
              _error = AppLocalizations.of(context)
                  .uiEnterValidPointsAndAnInterpolationX,
        );
      }
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final value = await backend.interpolate(_interpolationMethod, xs, ys, x);
      if (!mounted) {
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
      if (mounted) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    }
  }
}
