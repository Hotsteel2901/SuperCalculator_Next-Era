import '../../l10n/math_strings.dart';
import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/compute/calculation_models.dart';
import '../../core/history/history_repository.dart';
import '../../core/plot/plot_point.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class OdePage extends ConsumerStatefulWidget {
  const OdePage({super.key});

  @override
  ConsumerState<OdePage> createState() => _OdePageState();
}

class _OdePageState extends ConsumerState<OdePage> {
  final _expression = TextEditingController(text: 'y - x^2 + 1');
  final _x0 = TextEditingController(text: '0');
  final _y0 = TextEditingController(text: '0.5');
  final _xEnd = TextEditingController(text: '2');
  final _steps = TextEditingController(text: '200');
  String _method = 'RK4';
  List<String> _methods = const [];
  bool _compareMethods = true;
  List<PlotPoint> _points = const <PlotPoint>[];
  List<List<PlotPoint>> _series = const <List<PlotPoint>>[];
  String? _result;
  String? _error;
  bool _busy = false;

  void _changeComparison(bool enabled) {
    DraftBoundary.mark(context, this, !enabled);
    setState(() => _compareMethods = enabled);
  }

  @override
  void dispose() {
    _expression.dispose();
    _x0.dispose();
    _y0.dispose();
    _xEnd.dispose();
    _steps.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).ode,
      icon: Dial.deviceHub,
      subtitle: AppLocalizations.of(context).uiSolveDyDxFXYWith,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiInitialValueProblem,
            icon: Dial.timeline,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _expression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiFXY,
                    helperText: AppLocalizations.of(context).uiExampleYX21,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    _numberField(_x0, AppLocalizations.of(context).uiX),
                    _numberField(_y0, AppLocalizations.of(context).uiY),
                    _numberField(_xEnd, AppLocalizations.of(context).uiXEnd),
                    _numberField(_steps, AppLocalizations.of(context).uiSteps),
                    WorkbenchChoice<String>(
                      initialValue: _method,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiMethod,
                      ),
                      items:
                          <String>[
                                'RK4',
                                'Euler',
                                'Improved-Euler',
                                'Midpoint',
                                'RKF45',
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
                          setState(() => _method = value ?? 'RK4'),
                    ),
                  ],
                ),
                SettingsTile(
                  title: AppLocalizations.of(context).uiCompareAllFiveMethods,
                  subtitle: AppLocalizations.of(context)
                      .uiOverlayEulerHeunMidpointRk4AndRkf45,
                  onTap: _busy
                      ? null
                      : () => _changeComparison(!_compareMethods),
                  trailing: p.Switch(
                    semanticLabel: AppLocalizations.of(context)
                        .uiCompareAllFiveMethods,
                    value: _compareMethods,
                    onChanged: _busy ? null : _changeComparison,
                  ),
                ),
                p.FilledButton.icon(
                  onPressed: _busy ? null : _solve,
                  icon: const DialIcon(Dial.playArrow),
                  label: Text(AppLocalizations.of(context).uiSolveAndCompare),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ResultCard(
            value:
                _result ??
                AppLocalizations.of(context).uiRunTheSolverToSeeTheCurve,
            error: _error,
          ),
          if (_busy) ...<Widget>[
            const SizedBox(height: 12),
            const p.LinearProgressIndicator(),
          ],
          if (_points.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            FeatureCard(
              title: AppLocalizations.of(context).uiSolutionCurve,
              icon: Dial.showChart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ExpandableChart(
                    title: AppLocalizations.of(context).uiSolutionCurve,
                    semanticsLabel: _compareMethods
                        ? AppLocalizations.of(context)
                              .odeCompare(_series.length, _points.length)
                        : AppLocalizations.of(context)
                              .odeProfile(_points.length),
                    painter: LineSeriesPainter(
                      series: _series.isEmpty
                          ? <List<PlotPoint>>[_points]
                          : _series,
                      scheme: Theme.of(context).colorScheme,
                    ),
                  ),
                  if (_methods.length > 1)
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        for (final (i, method) in _methods.indexed)
                          if (_series[i].isNotEmpty)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DialIcon(
                                  Dial.showChart,
                                  size: 18,
                                  color: LineSeriesPainter.seriesColors(
                                    Theme.of(context).colorScheme,
                                  )[i],
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .mathTerm(method),
                                  ),
                                ),
                              ],
                            ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return WorkbenchField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
    );
  }

  List<PlotPoint> _toPoints(CalcOdeSolution solution) {
    final points = <PlotPoint>[];
    for (var i = 0; i < solution.xs.length && i < solution.ys.length; i++) {
      final y = solution.ys[i];
      if (y != null && y.isFinite) {
        points.add(PlotPoint(solution.xs[i], y));
      }
    }
    return points;
  }

  Future<void> _solve() async {
    final x0 = parseMathNumber(_x0.text);
    final y0 = parseMathNumber(_y0.text);
    final xEnd = parseMathNumber(_xEnd.text);
    final steps = int.tryParse(_steps.text.trim());
    if (x0 == null ||
        y0 == null ||
        xEnd == null ||
        steps == null ||
        steps < 1) {
      setState(() {
        _error = AppLocalizations.of(context).uiEnterValidInitialValues;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
      _points = const <PlotPoint>[];
      _series = const <List<PlotPoint>>[];
    });
    final backend = ref.read(calcBackendProvider);
    final methods = _compareMethods
        ? <String>['Euler', 'Improved-Euler', 'Midpoint', 'RK4', 'RKF45']
        : <String>[_method];
    try {
      final solutions = await Future.wait(
        methods.map(
          (method) => backend.solveOde(
            _expression.text,
            x0: x0,
            y0: y0,
            xEnd: xEnd,
            steps: steps.clamp(1, 10000).toInt(),
            method: method,
          ),
        ),
      );
      if (!mounted) {
        return;
      }
      final series = solutions.map(_toPoints).toList(growable: false);
      final points = _compareMethods
          ? (series.isEmpty
                ? const <PlotPoint>[]
                : series[methods.indexOf(_method)])
          : series.first;
      final successful = series.where((item) => item.isNotEmpty).length;
      final odeResult = successful == 0
          ? null
          : _compareMethods
          ? AppLocalizations.of(context).odeMethods(successful)
          : AppLocalizations.of(context).odeSamples(
              AppLocalizations.of(context).mathTerm(methods.first),
              points.length,
            );
      setState(() {
        _busy = false;
        _points = points;
        _series = series;
        _methods = methods;
        _result = odeResult;
        _error = successful == 0
            ? AppLocalizations.of(context).uiTheOdeCouldNotBeEvaluated
            : null;
      });
      if (odeResult != null) {
        recordCalculationHistory(
          ref,
          expression: 'dy/dx = ${_expression.text} (${methods.join(', ')})',
          result: odeResult,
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
          _error = AppLocalizations.of(context).uiTheOdeCouldNotBeEvaluated;
        });
      }
    }
  }
}
