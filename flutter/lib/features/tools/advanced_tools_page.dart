import '../../l10n/math_strings.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/ui/dial.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/calc_backend.dart';
import '../../core/backend/providers.dart';
import '../../core/compute/calculation_models.dart';
import '../../core/compute/computation.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';

String _calendarDefaultDate([int offsetDays = 0]) {
  final date = DateTime.now().toUtc().add(Duration(days: offsetDays));
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

class AdvancedToolsPage extends ConsumerStatefulWidget {
  const AdvancedToolsPage({super.key});

  @override
  ConsumerState<AdvancedToolsPage> createState() => _AdvancedToolsPageState();
}

class _AdvancedToolsPageState extends ConsumerState<AdvancedToolsPage> {
  final _real = TextEditingController(text: '1');
  final _imaginary = TextEditingController(text: '2');
  final _real2 = TextEditingController(text: '3');
  final _imaginary2 = TextEditingController(text: '4');
  final _integer = TextEditingController(text: '360');
  final _integer2 = TextEditingController(text: '48');
  final _modulus = TextEditingController(text: '1009');
  final _distributionX = TextEditingController(text: '1.96');
  final _distributionParameter = TextEditingController(text: '0,1');
  final _financePrincipal = TextEditingController(text: '250000');
  final _financeRate = TextEditingController(text: '0.045');
  final _financePeriods = TextEditingController(text: '360');
  final _financeCompounds = TextEditingController(text: '12');
  final _financeYears = TextEditingController(text: '10');
  final _financeCashFlows = TextEditingController(text: '-1000,300,400,500');
  final _financeSalvage = TextEditingController(text: '10000');
  final _financeYear = TextEditingController(text: '1');
  final _financeCoupon = TextEditingController(text: '0.05');
  final _financeMarket = TextEditingController(text: '0.04');
  final _financeContribution = TextEditingController(text: '1000');
  final _probabilityN = TextEditingController(text: '10');
  final _probabilityR = TextEditingController(text: '3');
  final _probabilityA = TextEditingController(text: '0.6');
  final _probabilityB = TextEditingController(text: '0.5');
  final _probabilityIntersection = TextEditingController(text: '0.2');
  final _calendarDate = TextEditingController(text: _calendarDefaultDate());
  final _calendarDate2 = TextEditingController(text: _calendarDefaultDate(30));
  final _calendarDays = TextEditingController(text: '7');
  final _customDefinitions = TextEditingController(text: 'f=x^2+1');
  final _customExpression = TextEditingController(text: 'f(3)');
  final _tableExpression = TextEditingController(text: 'sin(x)');
  final _tableStart = TextEditingController(text: '-3.14');
  final _tableEnd = TextEditingController(text: '3.14');
  final _tableRows = TextEditingController(text: '21');
  String _complexOperation = 'add';
  String _integerOperation = 'factor';
  int _bitwiseWidth = 32;
  String _distribution = 'normal';
  String _distributionQuantity = 'cdf';
  String _distributionObservation = '1.96';
  String _distributionProbability = '0.95';
  final _distributionDrafts = <String, String>{};
  static const _distributionFields = <String, (String, String)>{
    'normal': ('μ, σ', '0, 1'),
    't': ('ν', '5'),
    'chi2': ('k', '3'),
    'f': ('d₁, d₂', '5, 10'),
    'binomial': ('n, p', '20, 0.5'),
    'poisson': ('λ', '5'),
  };

  String _probabilityOperation = 'combination';
  String _calendarOperation = 'weekday';
  String _financeOperation = 'loan';
  String? _complexResult;
  String? _integerResult;
  CalcDistributionResult? _distributionResult;
  String? _financeResult;
  String? _probabilityResult;
  String? _calendarResult;
  String? _customResult;
  String? _tableResult;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    for (final controller in <TextEditingController>[
      _real,
      _imaginary,
      _real2,
      _imaginary2,
      _integer,
      _integer2,
      _modulus,
      _distributionX,
      _distributionParameter,
      _financePrincipal,
      _financeRate,
      _financePeriods,
      _financeCompounds,
      _financeYears,
      _financeCashFlows,
      _financeSalvage,
      _financeYear,
      _financeCoupon,
      _financeMarket,
      _financeContribution,
      _probabilityN,
      _probabilityR,
      _probabilityA,
      _probabilityB,
      _probabilityIntersection,
      _calendarDate,
      _calendarDate2,
      _calendarDays,
      _customDefinitions,
      _customExpression,
      _tableExpression,
      _tableStart,
      _tableEnd,
      _tableRows,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).uiAdvancedTools,
      icon: Dial.science,
      subtitle: AppLocalizations.of(context)
          .uiComplexNumbersNumberTheoryDistributionsFinanceAnd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _complexCard(context),
          const SizedBox(height: 16),
          _numberTheoryCard(context),
          const SizedBox(height: 16),
          _distributionCard(context),
          const SizedBox(height: 16),
          _financeCard(context),
          const SizedBox(height: 16),
          _probabilityCard(context),
          const SizedBox(height: 16),
          _calendarCard(context),
          const SizedBox(height: 16),
          _customFunctionCard(context),
          if (_busy) ...<Widget>[
            const SizedBox(height: 16),
            const p.LinearProgressIndicator(),
          ],
          if (_error != null) ...<Widget>[
            const SizedBox(height: 16),
            ResultCard(value: '', error: _error),
          ],
        ],
      ),
    );
  }

  Widget _complexCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiComplexNumbers,
      icon: Dial.blurCircular,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormRow(
            children: <Widget>[
              _numberField(_real, AppLocalizations.of(context).inputZReal),
              _numberField(_imaginary, AppLocalizations.of(context).inputZImag),
              _numberField(_real2, AppLocalizations.of(context).inputZReal1),
              _numberField(
                _imaginary2,
                AppLocalizations.of(context).inputZImag1,
              ),
            ],
          ),
          const SizedBox(height: 12),
          FormRow(
            children: <Widget>[
              WorkbenchChoice<String>(
                initialValue: _complexOperation,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiOperation,
                ),
                items:
                    <String>[
                          'add',
                          'subtract',
                          'multiply',
                          'divide',
                          'power',
                          'sin',
                          'cos',
                          'tan',
                          'exp',
                          'log',
                          'sqrt',
                          'conjugate',
                        ]
                        .map(
                          (value) => WorkbenchOption(
                            value: value,
                            child: Text(
                              AppLocalizations.of(context).mathTerm(value),
                            ),
                          ),
                        )
                        .toList(growable: false),
                onChanged: (value) =>
                    setState(() => _complexOperation = value ?? 'add'),
              ),
              p.FilledButton.icon(
                onPressed: _busy ? null : _calculateComplex,
                icon: const DialIcon(Dial.calculate),
                label: Text(AppLocalizations.of(context).uiCalculate),
              ),
            ],
          ),
          if (_complexResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_complexResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _numberTheoryCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiNumberTheoryAndBitwise,
      icon: Dial.numbers,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormRow(
            children: <Widget>[
              _numberField(_integer, AppLocalizations.of(context).inputN),
              _numberField(_integer2, AppLocalizations.of(context).inputM),
              _numberField(_modulus, AppLocalizations.of(context).inputModulus),
              WorkbenchChoice<String>(
                initialValue: _integerOperation,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiOperation,
                ),
                items:
                    <String>[
                          'factor',
                          'prime',
                          'gcd',
                          'lcm',
                          'fibonacci',
                          'modPow',
                          'totient',
                          'bitwise and',
                          'bitwise or',
                          'bitwise xor',
                          'bitwise not',
                          'bitwise shl',
                          'bitwise shr',
                        ]
                        .map(
                          (value) => WorkbenchOption(
                            value: value,
                            child: Text(
                              AppLocalizations.of(context).mathTerm(value),
                            ),
                          ),
                        )
                        .toList(growable: false),
                onChanged: (value) =>
                    setState(() => _integerOperation = value ?? 'factor'),
              ),
              WorkbenchChoice<int>(
                initialValue: _bitwiseWidth,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiBitWidth,
                ),
                items: <int>[8, 16, 32]
                    .map(
                      (value) => WorkbenchOption<int>(
                        value: value,
                        child: Text('$value'),
                      ),
                    )
                    .toList(growable: false),
                onChanged: (value) =>
                    setState(() => _bitwiseWidth = value ?? 32),
              ),
            ],
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _calculateInteger,
            icon: const DialIcon(Dial.functions),
            label: Text(AppLocalizations.of(context).uiRunNumberTheory),
          ),
          if (_integerResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_integerResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _distributionCard(BuildContext context) {
    final result = _distributionResult;
    return FeatureCard(
      title: AppLocalizations.of(context).uiProbabilityDistributions,
      icon: Dial.stackedBarChart,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormRow(
            children: <Widget>[
              WorkbenchChoice<String>(
                initialValue: _distribution,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiDistribution,
                ),
                items:
                    <String>['normal', 't', 'chi2', 'f', 'binomial', 'poisson']
                        .map(
                          (value) => WorkbenchOption(
                            value: value,
                            child: Text(
                              AppLocalizations.of(context).mathTerm(value),
                            ),
                          ),
                        )
                        .toList(growable: false),
                onChanged: _busy
                    ? null
                    : (value) {
                        if (value == null) return;
                        setState(() {
                          _distributionDrafts[_distribution] =
                              _distributionParameter.text;
                          _distribution = value;
                          _distributionParameter.text =
                              _distributionDrafts[value] ??
                              _distributionFields[value]!.$2;
                          _distributionResult = null;
                        });
                      },
              ),
              WorkbenchChoice<String>(
                initialValue: _distributionQuantity,
                decoration: InputDecoration(
                  labelText: nextEraText(context, 'Quantity', '计算量'),
                ),
                items: [
                  WorkbenchOption(
                    value: 'pdf',
                    child: Text(
                      nextEraText(context, 'Density / mass', '概率密度 / 质量'),
                    ),
                  ),
                  WorkbenchOption(
                    value: 'cdf',
                    child: Text(
                      nextEraText(context, 'Cumulative probability', '累计概率'),
                    ),
                  ),
                  WorkbenchOption(
                    value: 'ppf',
                    child: Text(nextEraText(context, 'Quantile', '分位数')),
                  ),
                ],
                onChanged: _busy
                    ? null
                    : (value) {
                        if (value == null) return;
                        setState(() {
                          if (_distributionQuantity == 'ppf') {
                            _distributionProbability = _distributionX.text;
                          } else {
                            _distributionObservation = _distributionX.text;
                          }
                          _distributionQuantity = value;
                          _distributionX.text = value == 'ppf'
                              ? _distributionProbability
                              : _distributionObservation;
                          _distributionResult = null;
                        });
                      },
              ),
            ],
          ),
          FormRow(
            children: [
              WorkbenchField(
                controller: _distributionX,
                decoration: InputDecoration(
                  labelText: _distributionQuantity == 'ppf'
                      ? nextEraText(context, 'Probability p (0–1)', '概率 p（0–1）')
                      : nextEraText(context, 'Observation x', '观察值 x'),
                ),
              ),
              WorkbenchField(
                controller: _distributionParameter,
                decoration: InputDecoration(
                  labelText: _distributionFields[_distribution]!.$1,
                  helperText: _distributionFields[_distribution]!.$2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _calculateDistribution,
            icon: const DialIcon(Dial.areaChart),
            label: Text(AppLocalizations.of(context).uiEvaluatePdfCdfPpf),
          ),
          if (result != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              _distributionSummary() ?? '',
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _financeCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiFinance,
      icon: Dial.accountBalance,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          WorkbenchChoice<String>(
            initialValue: _financeOperation,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).uiOperation,
            ),
            items:
                <String>[
                      'loan',
                      'compound',
                      'npv',
                      'irr',
                      'depreciation',
                      'bond',
                      'retirement',
                    ]
                    .map(
                      (value) => WorkbenchOption<String>(
                        value: value,
                        child: Text(
                          AppLocalizations.of(context).mathTerm(value),
                        ),
                      ),
                    )
                    .toList(growable: false),
            onChanged: (value) =>
                setState(() => _financeOperation = value ?? 'loan'),
          ),
          const SizedBox(height: 12),
          FormRow(
            children: <Widget>[
              _numberField(
                _financePrincipal,
                AppLocalizations.of(context).inputPrincipalFace,
              ),
              _numberField(
                _financeRate,
                AppLocalizations.of(context).inputAnnualMarketRate,
              ),
              _numberField(
                _financePeriods,
                AppLocalizations.of(context).inputPeriodsLife,
              ),
              _numberField(
                _financeCompounds,
                AppLocalizations.of(context).inputCompoundsYear,
              ),
              _numberField(
                _financeYears,
                AppLocalizations.of(context).inputYears,
              ),
            ],
          ),
          const SizedBox(height: 12),
          FormRow(
            children: <Widget>[
              _numberField(
                _financeCashFlows,
                AppLocalizations.of(context).inputCashFlows,
              ),
              _numberField(
                _financeSalvage,
                AppLocalizations.of(context).inputSalvageValue,
              ),
              _numberField(
                _financeYear,
                AppLocalizations.of(context).inputYear,
              ),
              _numberField(
                _financeCoupon,
                AppLocalizations.of(context).inputCouponRate,
              ),
              _numberField(
                _financeMarket,
                AppLocalizations.of(context).inputBondMarketRate,
              ),
              _numberField(
                _financeContribution,
                AppLocalizations.of(context).inputMonthlyContribution,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context).uiCashFlowsUseCommaSeparatedValuesFor,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _calculateFinance,
            icon: const DialIcon(Dial.payments),
            label: Text(AppLocalizations.of(context).uiCalculate),
          ),
          if (_financeResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_financeResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _probabilityCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiProbability,
      icon: Dial.percent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          WorkbenchChoice<String>(
            initialValue: _probabilityOperation,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).uiOperation,
            ),
            items:
                <String>[
                      'combination',
                      'permutation',
                      'binomial',
                      'complement',
                      'union',
                      'conditional',
                      'bayes',
                    ]
                    .map(
                      (value) => WorkbenchOption<String>(
                        value: value,
                        child: Text(
                          AppLocalizations.of(context).mathTerm(value),
                        ),
                      ),
                    )
                    .toList(growable: false),
            onChanged: (value) =>
                setState(() => _probabilityOperation = value ?? 'combination'),
          ),
          const SizedBox(height: 12),
          FormRow(
            children: <Widget>[
              _numberField(_probabilityN, AppLocalizations.of(context).inputN),
              _numberField(_probabilityR, AppLocalizations.of(context).inputRK),
              _numberField(
                _probabilityA,
                AppLocalizations.of(context).inputPAPrior,
              ),
              _numberField(
                _probabilityB,
                AppLocalizations.of(context).inputPBLikelihood,
              ),
              _numberField(
                _probabilityIntersection,
                AppLocalizations.of(context).inputPAAndBEvidence,
              ),
            ],
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _calculateProbability,
            icon: const DialIcon(Dial.calculate),
            label: Text(AppLocalizations.of(context).uiCalculateProbability),
          ),
          if (_probabilityResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_probabilityResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _calendarCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiCalendar,
      icon: Dial.calendarMonth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          WorkbenchChoice<String>(
            initialValue: _calendarOperation,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).uiOperation,
            ),
            items: <String>['weekday', 'difference', 'add']
                .map(
                  (value) => WorkbenchOption<String>(
                    value: value,
                    child: Text(
                      value == 'add'
                          ? AppLocalizations.of(context).calendarAdd
                          : AppLocalizations.of(context).mathTerm(value),
                    ),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) =>
                setState(() => _calendarOperation = value ?? 'weekday'),
          ),
          const SizedBox(height: 12),
          FormRow(
            children: <Widget>[
              WorkbenchField(
                controller: _calendarDate,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiDate,
                  hintText: 'YYYY-MM-DD',
                ),
              ),
              WorkbenchField(
                controller: _calendarDate2,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).uiSecondDate,
                  hintText: 'YYYY-MM-DD',
                ),
              ),
              _numberField(
                _calendarDays,
                AppLocalizations.of(context).inputDays,
              ),
            ],
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _calculateCalendar,
            icon: const DialIcon(Dial.eventAvailable),
            label: Text(AppLocalizations.of(context).uiCalculateDate),
          ),
          if (_calendarResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_calendarResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _customFunctionCard(BuildContext context) {
    return FeatureCard(
      title: AppLocalizations.of(context).uiCustomFunctionsAndTableSeed,
      icon: Dial.functions,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          WorkbenchField(
            controller: _customDefinitions,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).uiDefinitions,
              helperText: AppLocalizations.of(context).uiUseFX21GSin,
            ),
            style: const TextStyle(fontFamily: 'monospace'),
          ),
          const SizedBox(height: 12),
          WorkbenchField(
            controller: _customExpression,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).expression,
            ),
            style: const TextStyle(fontFamily: 'monospace'),
          ),
          const SizedBox(height: 12),
          p.FilledButton.icon(
            onPressed: _busy ? null : _evaluateCustom,
            icon: const DialIcon(Dial.playArrow),
            label: Text(AppLocalizations.of(context).uiEvaluateCustomFunction),
          ),
          if (_customResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_customResult!),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context).uiFunctionTable,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          WorkbenchField(
            controller: _tableExpression,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).uiFX,
              helperText: AppLocalizations.of(context)
                  .uiGenerateACsvReadyNumericTableFor,
            ),
            style: const TextStyle(fontFamily: 'monospace'),
          ),
          const SizedBox(height: 8),
          FormRow(
            children: <Widget>[
              _numberField(_tableStart, AppLocalizations.of(context).uiStart),
              _numberField(_tableEnd, AppLocalizations.of(context).uiEnd),
              _numberField(_tableRows, AppLocalizations.of(context).inputRows),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: <Widget>[
              p.OutlinedButton.icon(
                onPressed: _busy ? null : _buildFunctionTable,
                icon: const DialIcon(Dial.tableChart),
                label: Text(AppLocalizations.of(context).uiGenerateTable),
              ),
              p.OutlinedButton.icon(
                onPressed: _tableResult == null
                    ? null
                    : () async {
                        await Clipboard.setData(
                          ClipboardData(text: _tableResult!),
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                AppLocalizations.of(context).uiCsvCopied,
                              ),
                            ),
                          );
                        }
                      },
                icon: const DialIcon(Dial.copy),
                label: Text(AppLocalizations.of(context).uiCopyCsv),
              ),
            ],
          ),
          if (_tableResult != null) ...<Widget>[
            const SizedBox(height: 12),
            SelectableText(
              AppLocalizations.of(context).mathOutput(_tableResult!),
              style: const TextStyle(fontFamily: 'monospace'),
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

  Future<void> _calculateComplex() async {
    final values = <double?>[
      double.tryParse(_real.text),
      double.tryParse(_imaginary.text),
      double.tryParse(_real2.text),
      double.tryParse(_imaginary2.text),
    ];
    if (values.any((value) => value == null || !value.isFinite)) {
      return _showError('Enter four finite complex components.');
    }
    await _runBusy(
      () async {
        final result = await ref
            .read(calcBackendProvider)
            .complexOperation(
              _complexOperation,
              ComplexValue(values[0]!, values[1]!),
              ComplexValue(values[2]!, values[3]!),
            );
        _complexResult =
            '$result\n|z| = ${result.magnitude.toStringAsPrecision(10)}\narg(z) = ${result.phase.toStringAsPrecision(10)}';
      },
      historyExpression: 'complex $_complexOperation',
      historyResult: () => _complexResult,
    );
  }

  Future<void> _calculateInteger() async {
    final n = BigInt.tryParse(_integer.text.trim());
    final m = BigInt.tryParse(_integer2.text.trim());
    final modulus = BigInt.tryParse(_modulus.text.trim());
    if (n == null || m == null || modulus == null) {
      return _showError('Enter integer inputs.');
    }
    await _runBusy(
      () async {
        if (_integerOperation.startsWith('bitwise ')) {
          final value = await ref
              .read(calcBackendProvider)
              .bitwise(
                _integerOperation.replaceFirst('bitwise ', ''),
                n.toInt(),
                m.toInt(),
                _bitwiseWidth,
              );
          _integerResult = _formatBitwise(value, _bitwiseWidth);
          return;
        }
        _integerResult = switch (_integerOperation) {
          'factor' => DartComputation.formatFactors(
            DartComputation.factorInteger(n),
          ),
          'prime' => DartComputation.isPrime(n) ? 'prime' : 'not prime',
          'gcd' => '${DartComputation.gcd(n, m)}',
          'lcm' => '${DartComputation.lcm(n, m)}',
          'fibonacci' => '${DartComputation.fibonacci(n.toInt())}',
          'modPow' => '${DartComputation.modPow(n, m, modulus)}',
          'totient' => '${DartComputation.eulerTotient(n)}',
          _ => '',
        };
      },
      historyExpression: '$_integerOperation: ${_integer.text}',
      historyResult: () => _integerResult,
    );
  }

  String _formatBitwise(int value, int width) {
    final binary = value.toRadixString(2).padLeft(width, '0');
    final octal = value.toRadixString(8);
    final hexadecimal = value.toRadixString(16).toUpperCase();
    return 'bin = $binary\noct = $octal\ndec = $value\nhex = 0x$hexadecimal';
  }

  String? _distributionSummary() {
    final result = _distributionResult;
    if (result == null) return null;
    final value = switch (_distributionQuantity) {
      'cdf' => result.cdf,
      'ppf' => result.ppf,
      _ => result.pdf,
    };
    final label =
        _distributionQuantity == 'pdf' &&
            const {'poisson', 'binomial'}.contains(_distribution)
        ? 'PMF'
        : _distributionQuantity.toUpperCase();
    return '$label(${result.x}) = ${_format(value)}';
  }

  Future<void> _calculateDistribution() async {
    final x = double.tryParse(_distributionX.text.trim());
    if (x == null ||
        !x.isFinite ||
        (_distributionQuantity == 'ppf' && (x < 0 || x > 1))) {
      return _showError(
        nextEraText(
          context,
          'Enter a finite x or a quantile probability between 0 and 1.',
          '请输入有限观测值；分位数模式请输入 0 到 1 的概率。',
        ),
      );
    }
    final values = _distributionParameter.text
        .split(RegExp(r'[,;\s]+'))
        .where((value) => value.isNotEmpty)
        .map(double.tryParse)
        .toList();
    final expected = const {'normal', 'f', 'binomial'}.contains(_distribution)
        ? 2
        : 1;
    if (values.length != expected ||
        values.any((value) => value == null || !value.isFinite)) {
      return _showError(
        nextEraText(
          context,
          'Enter exactly $expected finite parameters.',
          '请输入恰好 $expected 个有限分布参数。',
        ),
      );
    }
    final first = values[0]!;
    final second = expected == 2 ? values[1]! : 0.0;
    final valid = switch (_distribution) {
      'normal' => second > 0,
      'f' => first > 0 && second > 0,
      'binomial' =>
        first >= 0 &&
            first == first.truncateToDouble() &&
            second >= 0 &&
            second <= 1,
      _ => first > 0,
    };
    if (!valid) {
      return _showError(
        nextEraText(
          context,
          'Parameters are outside the distribution domain.',
          '参数超出该分布的取值范围。',
        ),
      );
    }
    final parameters = switch (_distribution) {
      'normal' => <String, double>{
        'mu': values.isNotEmpty ? values[0]! : 0,
        'sigma': values.length > 1 ? values[1]! : 1,
      },
      't' => <String, double>{'nu': values.isNotEmpty ? values[0]! : 5},
      'chi2' => <String, double>{'k': values.isNotEmpty ? values[0]! : 3},
      'f' => <String, double>{
        'd1': values.isNotEmpty ? values[0]! : 5,
        'd2': values.length > 1 ? values[1]! : 10,
      },
      'binomial' => <String, double>{
        'n': values.isNotEmpty ? values[0]! : 20,
        'p': values.length > 1 ? values[1]! : .5,
      },
      _ => <String, double>{'lambda': values.isNotEmpty ? values[0]! : 5},
    };
    await _runBusy(
      () async {
        _distributionResult = await ref
            .read(calcBackendProvider)
            .distribution(_distribution, x, parameters);
      },
      historyExpression: '$_distribution $_distributionQuantity($x)',
      historyResult: _distributionSummary,
    );
  }

  Future<void> _calculateProbability() async {
    final n = int.tryParse(_probabilityN.text.trim());
    final r = int.tryParse(_probabilityR.text.trim());
    final a = double.tryParse(_probabilityA.text.trim());
    final b = double.tryParse(_probabilityB.text.trim());
    final intersection = double.tryParse(_probabilityIntersection.text.trim());
    if (n == null ||
        r == null ||
        a == null ||
        b == null ||
        intersection == null) {
      return _showError('Enter valid probability inputs.');
    }
    await _runBusy(
      () async {
        final result = switch (_probabilityOperation) {
          'combination' => 'C($n, $r) = ${DartComputation.combination(n, r)}',
          'permutation' => 'P($n, $r) = ${DartComputation.permutation(n, r)}',
          'binomial' =>
            'P(X=$r) = ${DartComputation.binomialProbability(n: n, k: r, p: a).toStringAsPrecision(12)}\nmean = ${DartComputation.binomialMean(n, a).toStringAsPrecision(12)}\nvariance = ${DartComputation.binomialVariance(n, a).toStringAsPrecision(12)}',
          'complement' =>
            'P(not A) = ${DartComputation.complementProbability(a).toStringAsPrecision(12)}',
          'union' =>
            'P(A or B) = ${DartComputation.unionProbability(eventA: a, eventB: b, intersection: intersection).toStringAsPrecision(12)}',
          'conditional' =>
            'P(A | B) = ${DartComputation.conditionalProbability(intersection: intersection, given: b).toStringAsPrecision(12)}',
          'bayes' =>
            'P(A | evidence) = ${DartComputation.bayesProbability(prior: a, likelihood: b, evidence: intersection).toStringAsPrecision(12)}',
          _ => '',
        };
        _probabilityResult = result;
      },
      historyExpression: 'probability $_probabilityOperation',
      historyResult: () => _probabilityResult,
    );
  }

  Future<void> _calculateCalendar() async {
    await _runBusy(
      () async {
        _calendarResult = switch (_calendarOperation) {
          'weekday' => _weekdayLabel(
            context,
            DartComputation.calendarWeekday(_calendarDate.text),
          ),
          'difference' =>
            '${DartComputation.calendarDateDifference(_calendarDate.text, _calendarDate2.text)} days',
          'add' => DartComputation.calendarAddDays(
            _calendarDate.text,
            int.parse(_calendarDays.text.trim()),
          ),
          _ => '',
        };
      },
      historyExpression: 'calendar $_calendarOperation: ${_calendarDate.text}',
      historyResult: () => _calendarResult,
    );
  }

  String _weekdayLabel(BuildContext context, int weekday) {
    const english = <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const chinese = <String>['周一', '周二', '周三', '周四', '周五', '周六', '周日'];
    return nextEraText(context, english[weekday - 1], chinese[weekday - 1]);
  }

  Future<void> _calculateFinance() async {
    final principal = double.tryParse(_financePrincipal.text.trim());
    final rate = double.tryParse(_financeRate.text.trim());
    final periods = int.tryParse(_financePeriods.text.trim());
    final compounds = int.tryParse(_financeCompounds.text.trim());
    final years = double.tryParse(_financeYears.text.trim());
    final salvage = double.tryParse(_financeSalvage.text.trim());
    final year = int.tryParse(_financeYear.text.trim());
    final coupon = double.tryParse(_financeCoupon.text.trim());
    final market = double.tryParse(_financeMarket.text.trim());
    final contribution = double.tryParse(_financeContribution.text.trim());
    final cashFlows = _financeCashFlows.text
        .split(RegExp(r'[,;\s]+'))
        .where((value) => value.trim().isNotEmpty)
        .map(double.tryParse)
        .toList(growable: false);
    if (principal == null ||
        rate == null ||
        periods == null ||
        compounds == null ||
        years == null ||
        salvage == null ||
        year == null ||
        coupon == null ||
        market == null ||
        contribution == null ||
        cashFlows.any((value) => value == null)) {
      return _showError('Enter valid finance inputs.');
    }
    await _runBusy(
      () async {
        final backend = ref.read(calcBackendProvider);
        final values = cashFlows.whereType<double>().toList(growable: false);
        switch (_financeOperation) {
          case 'loan':
            _financeResult = await _formatFinanceLoan(
              backend,
              principal,
              rate,
              periods,
            );
          case 'compound':
            final value = await backend.compoundInterest(
              principal: principal,
              annualRate: rate,
              compoundsPerYear: compounds,
              years: years,
            );
            _financeResult = 'future value = ${value.toStringAsPrecision(12)}';
          case 'npv':
            final value = await backend.npv(rate, values);
            _financeResult = 'NPV = ${value.toStringAsPrecision(12)}';
          case 'irr':
            _financeResult =
                'IRR = ${_formatNullable(await backend.irr(values))}';
          case 'depreciation':
            final value = await backend.straightLineDepreciation(
              principal,
              salvage,
              periods,
              year,
            );
            _financeResult =
                'annual depreciation = ${value.toStringAsPrecision(12)}';
          case 'bond':
            final value = await backend.bondPrice(
              faceValue: principal,
              couponRate: coupon,
              marketRate: market,
              periods: periods,
            );
            _financeResult = 'bond price = ${value.toStringAsPrecision(12)}';
          case 'retirement':
            final value = await backend.retirementFutureValue(
              initialBalance: principal,
              monthlyContribution: contribution,
              annualRate: rate,
              years: years,
            );
            _financeResult = 'future value = ${value.toStringAsPrecision(12)}';
        }
      },
      historyExpression: 'finance $_financeOperation',
      historyResult: () => _financeResult,
    );
  }

  Future<String> _formatFinanceLoan(
    CalcBackend backend,
    double principal,
    double rate,
    int periods,
  ) async {
    final payment = await backend.loanPayment(
      principal: principal,
      annualRate: rate,
      periods: periods,
    );
    final total = payment * periods;
    return 'payment / month = ${payment.toStringAsPrecision(12)}\ntotal paid = ${total.toStringAsPrecision(12)}';
  }

  String _formatNullable(double? value) =>
      value == null ? 'not found' : '${(value * 100).toStringAsPrecision(10)}%';

  Future<void> _evaluateCustom() async {
    final definitions = <String, String>{};
    for (final item in _customDefinitions.text.split(RegExp(r'[;\n]+'))) {
      final pair = item.split('=');
      if (pair.length == 2 && pair[0].trim().isNotEmpty) {
        definitions[pair[0].trim()] = pair[1].trim();
      }
    }
    if (definitions.isEmpty) {
      return _showError('Add at least one definition such as f=x^2+1.');
    }
    await _runBusy(
      () async {
        final value = DartComputation.evaluateCustom(
          _customExpression.text,
          definitions,
        );
        if (!value.isFinite) {
          throw const FormatException(
            'Custom function returned a non-finite value.',
          );
        }
        _customResult = value.toStringAsPrecision(12);
      },
      historyExpression: _customExpression.text,
      historyResult: () => _customResult,
    );
  }

  Future<void> _buildFunctionTable() async {
    final start = double.tryParse(_tableStart.text);
    final end = double.tryParse(_tableEnd.text);
    final rows = int.tryParse(_tableRows.text);
    if (start == null || end == null || rows == null || rows < 2) {
      return _showError('Enter a valid range and at least two rows.');
    }
    await _runBusy(
      () async {
        final csv = DartComputation.functionTableCsv(
          _tableExpression.text,
          start,
          end,
          rows,
        );
        if (csv.isEmpty) {
          throw const FormatException('函数表参数输入无效。');
        }
        _tableResult = csv;
      },
      historyExpression: 'table ${_tableExpression.text}',
      historyResult: () => _tableResult,
    );
  }

  Future<void> _runBusy(
    Future<void> Function() action, {
    String? historyExpression,
    String? Function()? historyResult,
  }) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    var completed = false;
    try {
      await action();
      completed = true;
    } on FormatException catch (error) {
      _error = error.message;
    } catch (_) {
      _error = 'The operation could not be completed.';
    }
    if (mounted) {
      setState(() => _busy = false);
      if (completed && historyExpression != null && historyResult != null) {
        final result = historyResult();
        if (result != null && result.isNotEmpty) {
          recordCalculationHistory(
            ref,
            expression: historyExpression,
            result: result,
            backend: ref.read(calcBackendProvider).name,
          );
        }
      }
    }
  }

  Future<void> _showError(String message) async {
    if (mounted) setState(() => _error = message);
  }

  String _format(double? value) =>
      value == null ? '—' : value.toStringAsPrecision(12);
}
