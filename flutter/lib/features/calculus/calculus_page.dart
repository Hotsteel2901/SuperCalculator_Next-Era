import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class CalculusPage extends ConsumerStatefulWidget {
  const CalculusPage({super.key});

  @override
  ConsumerState<CalculusPage> createState() => _CalculusPageState();
}

class _CalculusPageState extends ConsumerState<CalculusPage> {
  final _expression = TextEditingController(text: 'sin(x)');
  final _secondExpression = TextEditingController(text: '0');
  final _x = TextEditingController(text: '1');
  final _a = TextEditingController(text: '0');
  final _b = TextEditingController(text: 'pi');
  final _order = TextEditingController(text: '4');
  String? _result;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _expression.dispose();
    _secondExpression.dispose();
    _x.dispose();
    _a.dispose();
    _b.dispose();
    _order.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = l10n.calculus;
    return FeaturePageFrame(
      title: title,
      icon: Dial.functions,
      subtitle: AppLocalizations.of(context)
          .uiDerivativesIntegralsAndNumericalLimitsUseThe,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiCalculusWorkspace,
            icon: Dial.tune,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _expression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiFX,
                    hintText: 'sin(x)',
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                WorkbenchField(
                  controller: _secondExpression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)
                        .uiGXForAreaBetweenCurves,
                    hintText: '0',
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    WorkbenchField(
                      controller: _x,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiPointX,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _a,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiIntervalA,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _b,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiIntervalB,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    WorkbenchField(
                      controller: _order,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiTaylorOrder,
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: <Widget>[
                    p.FilledButton.icon(
                      onPressed: _busy ? null : () => _run('derivative'),
                      icon: const DialIcon(Dial.trendingUp),
                      label: Text(AppLocalizations.of(context).uiDerivative),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('second'),
                      icon: const DialIcon(Dial.showChart),
                      label: Text(
                        AppLocalizations.of(context).uiSecondDerivative,
                      ),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('integral'),
                      icon: const DialIcon(Dial.areaChart),
                      label: Text(
                        AppLocalizations.of(context).uiAdaptiveIntegral,
                      ),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('limit'),
                      icon: const DialIcon(Dial.callMissed),
                      label: Text(AppLocalizations.of(context).uiLimit),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('minimum'),
                      icon: const DialIcon(Dial.verticalAlignBottom),
                      label: Text(AppLocalizations.of(context).uiMinimumX),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('maximum'),
                      icon: const DialIcon(Dial.verticalAlignTop),
                      label: Text(AppLocalizations.of(context).uiMaximumX),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('area'),
                      icon: const DialIcon(Dial.compareArrows),
                      label: Text(AppLocalizations.of(context).uiAreaBetween),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('taylor'),
                      icon: const DialIcon(Dial.functions),
                      label: Text(AppLocalizations.of(context).uiTaylorSeries),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('arc'),
                      icon: const DialIcon(Dial.timeline),
                      label: Text(AppLocalizations.of(context).uiArcLength),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('disk'),
                      icon: const DialIcon(Dial.circle),
                      label: Text(AppLocalizations.of(context).uiDiskVolume),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('washer'),
                      icon: const DialIcon(Dial.donutLarge),
                      label: Text(AppLocalizations.of(context).uiWasherVolume),
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : () => _run('shell'),
                      icon: const DialIcon(Dial.rotate90DegreesCcw),
                      label: Text(AppLocalizations.of(context).uiShellVolume),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ResultCard(
            value: _result ?? AppLocalizations.of(context).uiChooseAnOperation,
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

  Future<void> _run(String operation) async {
    final x = parseMathNumber(_x.text);
    final a = parseMathNumber(_a.text);
    final b = parseMathNumber(_b.text);
    if (x == null || a == null || b == null) {
      setState(() {
        _error = AppLocalizations.of(context)
            .uiEnterValidNumericValuesUsePiWhen;
        _result = null;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    final backend = ref.read(calcBackendProvider);
    try {
      if (operation == 'taylor') {
        final order = int.tryParse(_order.text.trim());
        if (order == null || order < 0 || order > 12) {
          if (mounted) {
            setState(() {
              _busy = false;
              _error = AppLocalizations.of(context)
                  .uiTaylorOrderMustBeBetween0And;
            });
          }
          return;
        }
        final coefficients = await backend.taylorCoefficients(
          _expression.text,
          x,
          order,
        );
        if (!mounted) return;
        final formatted = coefficients
            ?.asMap()
            .entries
            .map(
              (entry) =>
                  'c${entry.key} = ${entry.value?.toStringAsPrecision(12) ?? 'undefined'}',
            )
            .join('\n');
        setState(() {
          _busy = false;
          _result = formatted;
          _error = coefficients == null
              ? AppLocalizations.of(context).uiTaylorSeriesFailed
              : null;
        });
        if (formatted != null) {
          recordCalculationHistory(
            ref,
            expression: 'Taylor(${_expression.text}, x=$x, order=$order)',
            result: formatted,
            backend: backend.name,
          );
        }
        return;
      }
      final result = switch (operation) {
        'integral' => await backend.integrate(_expression.text, a, b),
        'limit' => await backend.limit(_expression.text, x),
        'minimum' => await backend.extremum(_expression.text, a, b),
        'maximum' => await backend.extremum(
          _expression.text,
          a,
          b,
          minimum: false,
        ),
        'area' => await backend.areaBetweenCurves(
          _expression.text,
          _secondExpression.text,
          a,
          b,
        ),
        'arc' => await backend.arcLength(_expression.text, a, b),
        'disk' => await backend.volumeDisk(_expression.text, a, b),
        'washer' => await backend.volumeWasher(
          _expression.text,
          _secondExpression.text,
          a,
          b,
        ),
        'shell' => await backend.volumeShell(_expression.text, a, b),
        _ => await backend.derivative(
          _expression.text,
          x,
          second: operation == 'second',
        ),
      };
      if (!mounted) {
        return;
      }
      setState(() {
        _busy = false;
        _result = result.value?.toStringAsPrecision(12);
        _error = result.error;
      });
      if (result.value != null) {
        recordCalculationHistory(
          ref,
          expression: '${operation.toUpperCase()}: ${_expression.text}',
          result: result.value!.toStringAsPrecision(12),
          backend: result.backend,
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
          _error = AppLocalizations.of(context).uiTheCalculusOperationFailed;
        });
      }
    }
  }
}
