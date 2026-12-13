import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class EquationsPage extends ConsumerStatefulWidget {
  const EquationsPage({super.key});

  @override
  ConsumerState<EquationsPage> createState() => _EquationsPageState();
}

class _EquationsPageState extends ConsumerState<EquationsPage> {
  final _expression = TextEditingController(text: 'x^2 - 2');
  final _secondExpression = TextEditingController(text: 'x');
  final _guess = TextEditingController(text: '1');
  final _systemY = TextEditingController(text: '1');
  final _minimum = TextEditingController(text: '-10');
  final _maximum = TextEditingController(text: '10');
  String? _result;
  String? _error;
  bool _busy = false;
  bool _extremumMinimum = true;

  @override
  void dispose() {
    _expression.dispose();
    _secondExpression.dispose();
    _guess.dispose();
    _systemY.dispose();
    _minimum.dispose();
    _maximum.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).equations,
      icon: Dial.accountTree,
      subtitle: AppLocalizations.of(context)
          .uiUseBoundedNewtonIterationsAndScanAn,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiRootFinder,
            icon: Dial.radar,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _expression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiFX0,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                WorkbenchField(
                  controller: _secondExpression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiGXOrGXY,
                    helperText: AppLocalizations.of(context)
                        .uiUsedForIntersectionsAnd2dSystems,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                // The second field carries a helper line; the next row of
                // fields needs extra room so their labels do not sit on it.
                const SizedBox(height: 18),
                FormRow(
                  children: <Widget>[
                    WorkbenchField(
                      controller: _guess,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiInitialGuess,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _minimum,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).pocketMin,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _maximum,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).pocketMax,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _systemY,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiSystemY,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: <Widget>[
                    p.FilledButton.icon(
                      onPressed: _busy ? null : _solve,
                      icon: const DialIcon(Dial.bolt),
                      label: Text(AppLocalizations.of(context).uiSolve),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _scanRoots,
                      icon: const DialIcon(Dial.search),
                      label: Text(AppLocalizations.of(context).uiScanRoots),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _findIntersections,
                      icon: const DialIcon(Dial.mergeType),
                      label: Text(AppLocalizations.of(context).uiIntersections),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _solveSystem,
                      icon: const DialIcon(Dial.grid3x3),
                      label: Text(AppLocalizations.of(context).uiSolve2dSystem),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _tangent,
                      icon: const DialIcon(Dial.showChart),
                      label: Text(AppLocalizations.of(context).uiTangentNormal),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () {
                              setState(() => _extremumMinimum = true);
                              _findExtremum();
                            },
                      icon: const DialIcon(Dial.arrowDownward),
                      label: Text(AppLocalizations.of(context).pocketMin),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () {
                              setState(() => _extremumMinimum = false);
                              _findExtremum();
                            },
                      icon: const DialIcon(Dial.arrowUpward),
                      label: Text(AppLocalizations.of(context).pocketMax),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ResultCard(
            value: _result ?? AppLocalizations.of(context).uiNoRootComputedYet,
            error: _error,
          ),
          if (_busy) ...<Widget>[
            const SizedBox(height: 12),
            const p.LinearProgressIndicator(),
          ],
        ],
      ),
    );
  }

  Future<void> _solve() async {
    final guess = parseMathNumber(_guess.text);
    final minimum = parseMathNumber(_minimum.text);
    final maximum = parseMathNumber(_maximum.text);
    if (guess == null || minimum == null || maximum == null) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    final result = await ref
        .read(calcBackendProvider)
        .solve(
          _expression.text,
          guess: guess,
          minimum: minimum,
          maximum: maximum,
        );
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = false;
      _result = result.value == null
          ? null
          : 'x = ${result.value!.toStringAsPrecision(12)}';
      _error = result.error;
    });
    if (result.value != null) {
      recordCalculationHistory(
        ref,
        expression: '${_expression.text} = 0',
        result: 'x = ${result.value!.toStringAsPrecision(12)}',
        backend: result.backend,
      );
    }
  }

  Future<void> _scanRoots() async {
    final minimum = parseMathNumber(_minimum.text);
    final maximum = parseMathNumber(_maximum.text);
    if (minimum == null || maximum == null || minimum >= maximum) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    final backend = ref.read(calcBackendProvider);
    try {
      final roots = await backend.scanRoots(
        _expression.text,
        minimum,
        maximum,
        samples: 1024,
      );
      if (!mounted) return;
      final rootsText = roots.isEmpty
          ? null
          : roots.map((root) => root.toStringAsPrecision(10)).join(', ');
      setState(() {
        _busy = false;
        _result =
            rootsText ??
            AppLocalizations.of(context).uiNoRootsFoundInTheInterval;
      });
      if (rootsText != null) {
        recordCalculationHistory(
          ref,
          expression: 'scan roots: ${_expression.text}',
          result: rootsText,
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
    return;
  }

  Future<void> _findIntersections() async {
    final minimum = parseMathNumber(_minimum.text);
    final maximum = parseMathNumber(_maximum.text);
    if (minimum == null || maximum == null || minimum >= maximum) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final roots = await backend.intersections(
        _expression.text,
        _secondExpression.text,
        minimum,
        maximum,
      );
      if (!mounted) {
        return;
      }
      final intersectionsText = roots.isEmpty
          ? null
          : roots
                .map((root) => 'x = ${root.toStringAsPrecision(10)}')
                .join(', ');
      setState(() {
        _busy = false;
        _result =
            intersectionsText ??
            AppLocalizations.of(context).uiNoIntersectionsFound;
      });
      if (intersectionsText != null) {
        recordCalculationHistory(
          ref,
          expression: '${_expression.text} = ${_secondExpression.text}',
          result: intersectionsText,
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

  Future<void> _solveSystem() async {
    final x = parseMathNumber(_guess.text);
    final y = parseMathNumber(_systemY.text);
    if (x == null || y == null) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final solution = await ref
          .read(calcBackendProvider)
          .solveSystem2d(_expression.text, _secondExpression.text, x: x, y: y);
      if (!mounted) {
        return;
      }
      final solutionText = solution == null
          ? null
          : 'x = ${solution['x']!.toStringAsPrecision(12)}, y = ${solution['y']!.toStringAsPrecision(12)}';
      setState(() {
        _busy = false;
        _result = solutionText;
        _error = solution == null
            ? AppLocalizations.of(context).uiThe2dSystemDidNotConverge
            : null;
      });
      if (solutionText != null) {
        recordCalculationHistory(
          ref,
          expression: '${_expression.text} = 0; ${_secondExpression.text} = 0',
          result: solutionText,
          backend: ref.read(calcBackendProvider).name,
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

  Future<void> _findExtremum() async {
    final minimum = parseMathNumber(_minimum.text);
    final maximum = parseMathNumber(_maximum.text);
    if (minimum == null || maximum == null || minimum >= maximum) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final point = await backend.extremum(
        _expression.text,
        minimum,
        maximum,
        minimum: _extremumMinimum,
      );
      if (!mounted) return;
      final result = point.value == null
          ? null
          : '${_extremumMinimum ? 'minimum' : 'maximum'} at x = '
                '${point.value!.toStringAsPrecision(12)}';
      setState(() {
        _busy = false;
        _result = result;
        _error = point.error;
      });
      if (result != null) {
        recordCalculationHistory(
          ref,
          expression:
              '${_extremumMinimum ? 'min' : 'max'} ${_expression.text} '
              'on [$minimum, $maximum]',
          result: result,
          backend: point.backend,
        );
      }
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = error.message;
      });
    }
  }

  Future<void> _tangent() async {
    final x = parseMathNumber(_guess.text);
    if (x == null) {
      _invalidInput();
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final value = await backend.tangentAndNormal(_expression.text, x);
      if (!mounted) {
        return;
      }
      final normal = value?['normalSlope'];
      final tangentText = value == null
          ? null
          : 'point = (${x.toStringAsPrecision(10)}, ${value['y']!.toStringAsPrecision(10)})\n'
                'tangent slope = ${value['slope']!.toStringAsPrecision(10)}\n'
                'normal slope = ${normal!.isFinite ? normal.toStringAsPrecision(10) : "vertical"}';
      setState(() {
        _busy = false;
        _result = tangentText;
        _error = value == null
            ? AppLocalizations.of(context).uiTheTangentCouldNotBeEvaluated
            : null;
      });
      if (tangentText != null) {
        recordCalculationHistory(
          ref,
          expression: 'tangent/normal: ${_expression.text} at x=$x',
          result: tangentText,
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

  void _invalidInput() {
    setState(() {
      _error = AppLocalizations.of(context)
          .uiEnterAValidIntervalAndNumericGuess;
      _result = null;
    });
  }
}
