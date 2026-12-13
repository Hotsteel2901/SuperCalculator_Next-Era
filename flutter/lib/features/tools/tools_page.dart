import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/compute/computation.dart';
import '../../core/compute/expression_intelligence.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class ToolsPage extends ConsumerStatefulWidget {
  const ToolsPage({super.key});

  @override
  ConsumerState<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends ConsumerState<ToolsPage> {
  final _baseInput = TextEditingController(text: 'FF');
  final _baseFrom = TextEditingController(text: '16');
  final _baseTo = TextEditingController(text: '2');
  final _unitValue = TextEditingController(text: '10');
  final _exactExpr = TextEditingController(text: '0.1 + 0.2');
  String _category = 'Length';
  String _fromUnit = 'm';
  String _toUnit = 'ft';
  String? _baseResult;
  String? _unitResult;
  String? _exactResult;
  String? _error;

  static const _units = <String, List<String>>{
    'Length': <String>[
      'm',
      'km',
      'cm',
      'mm',
      'μm',
      'nm',
      'in',
      'ft',
      'yd',
      'mi',
    ],
    'Weight': <String>['kg', 'g', 'mg', 't', 'lb', 'oz'],
    'Temperature': <String>['°C', '°F', 'K'],
    'Time': <String>['ms', 's', 'min', 'h', 'day', 'week'],
    'Data': <String>['B', 'KB', 'MB', 'GB', 'TB'],
    'Speed': <String>['m/s', 'km/h', 'mph', 'knot'],
    'Angle': <String>['rad', 'deg', 'grad'],
    'Area': <String>['m²', 'km²', 'cm²', 'ha', 'ft²', 'acre'],
    'Volume': <String>['L', 'mL', 'm³', 'cm³', 'gal'],
    'Pressure': <String>['Pa', 'kPa', 'MPa', 'bar', 'atm', 'psi', 'mmHg'],
    'Energy': <String>['J', 'kJ', 'cal', 'kcal', 'kWh', 'eV'],
    'Power': <String>['W', 'kW', 'MW', 'hp'],
    'Frequency': <String>['Hz', 'kHz', 'MHz', 'GHz'],
  };

  static const _categoryLabelsZh = <String, String>{
    'Length': '长度',
    'Weight': '质量',
    'Temperature': '温度',
    'Time': '时间',
    'Data': '数据存储',
    'Speed': '速度',
    'Angle': '角度',
    'Area': '面积',
    'Volume': '体积',
    'Pressure': '压强',
    'Energy': '能量',
    'Power': '功率',
    'Frequency': '频率',
  };

  static const _constants =
      <
        ({
          String symbol,
          String nameZh,
          String nameEn,
          String value,
          String unit,
        })
      >[
        (
          symbol: 'c',
          nameZh: '真空光速',
          nameEn: 'Speed of light',
          value: '299792458',
          unit: 'm/s',
        ),
        (
          symbol: 'h',
          nameZh: '普朗克常数',
          nameEn: 'Planck constant',
          value: '6.62607015e-34',
          unit: 'J·s',
        ),
        (
          symbol: 'G',
          nameZh: '万有引力常数',
          nameEn: 'Gravitational constant',
          value: '6.67430e-11',
          unit: 'm³/(kg·s²)',
        ),
        (
          symbol: 'kB',
          nameZh: '玻尔兹曼常数',
          nameEn: 'Boltzmann constant',
          value: '1.380649e-23',
          unit: 'J/K',
        ),
        (
          symbol: 'NA',
          nameZh: '阿伏伽德罗常数',
          nameEn: 'Avogadro constant',
          value: '6.02214076e23',
          unit: 'mol⁻¹',
        ),
        (
          symbol: 'e₀',
          nameZh: '元电荷',
          nameEn: 'Elementary charge',
          value: '1.602176634e-19',
          unit: 'C',
        ),
        (
          symbol: 'R',
          nameZh: '摩尔气体常数',
          nameEn: 'Molar gas constant',
          value: '8.314462618',
          unit: 'J/(mol·K)',
        ),
        (
          symbol: 'g₀',
          nameZh: '标准重力加速度',
          nameEn: 'Standard gravity',
          value: '9.80665',
          unit: 'm/s²',
        ),
        (
          symbol: 'π',
          nameZh: '圆周率',
          nameEn: 'Pi',
          value: '3.141592653589793',
          unit: '',
        ),
        (
          symbol: 'e',
          nameZh: '自然常数',
          nameEn: "Euler's number",
          value: '2.718281828459045',
          unit: '',
        ),
        (
          symbol: 'φ',
          nameZh: '黄金比例',
          nameEn: 'Golden ratio',
          value: '1.618033988749895',
          unit: '',
        ),
      ];

  @override
  void dispose() {
    _baseInput.dispose();
    _baseFrom.dispose();
    _baseTo.dispose();
    _unitValue.dispose();
    _exactExpr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final units = _units[_category]!;
    if (!units.contains(_fromUnit)) _fromUnit = units.first;
    if (!units.contains(_toUnit)) _toUnit = units.last;
    final isZh = Localizations.localeOf(context).languageCode == 'zh';

    return FeaturePageFrame(
      title: AppLocalizations.of(context).tools,
      icon: Dial.build,
      subtitle: AppLocalizations.of(context)
          .uiHighPrecisionArithmeticBaseConversion13Physical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiHighPrecisionExactCalculator,
            icon: Dial.verified,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _exactExpr,
                  onSubmitted: (_) => _evaluateExact(),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)
                        .uiDecimalOrScientificExpression,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                p.FilledButton.icon(
                  onPressed: _evaluateExact,
                  icon: const DialIcon(Dial.calculate),
                  label: Text(AppLocalizations.of(context).uiComputeExact),
                ),
                if (_exactResult != null) ...<Widget>[
                  const SizedBox(height: 12),
                  ResultCard(
                    label: AppLocalizations.of(context).uiExactResult,
                    value: _exactResult!,
                    onCopy: () => copyToClipboard(context, _exactResult!),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          FeatureCard(
            title: AppLocalizations.of(context).uiBaseConverter,
            icon: Dial.numbers,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _baseInput,
                  onSubmitted: (_) => _convertBase(),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiInput,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    _baseField(
                      _baseFrom,
                      AppLocalizations.of(context).uiFromBase,
                    ),
                    _baseField(_baseTo, AppLocalizations.of(context).uiToBase),
                    p.FilledButton.icon(
                      onPressed: _convertBase,
                      icon: const DialIcon(Dial.transform),
                      label: Text(AppLocalizations.of(context).uiConvert),
                    ),
                  ],
                ),
                if (_baseResult != null) ...<Widget>[
                  const SizedBox(height: 12),
                  ResultCard(
                    label: AppLocalizations.of(context).uiConverted,
                    value: _baseResult!,
                    onCopy: () => copyToClipboard(context, _baseResult!),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          FeatureCard(
            title: AppLocalizations.of(context).uiUnitConverter,
            icon: Dial.swapHoriz,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchChoice<String>(
                  initialValue: _category,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiCategory,
                  ),
                  items: _units.keys
                      .map(
                        (item) => WorkbenchOption<String>(
                          value: item,
                          child: Text(
                            isZh ? (_categoryLabelsZh[item] ?? item) : item,
                          ),
                        ),
                      )
                      .toList(growable: false),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _category = value;
                        _fromUnit = _units[value]!.first;
                        _toUnit = _units[value]!.last;
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    WorkbenchField(
                      controller: _unitValue,
                      onSubmitted: (_) => _convertUnit(),
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiValue,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                    ),
                    _unitDropdown(
                      units,
                      _fromUnit,
                      AppLocalizations.of(context).uiFrom,
                      (value) => setState(() => _fromUnit = value),
                    ),
                    _unitDropdown(
                      units,
                      _toUnit,
                      AppLocalizations.of(context).uiTo,
                      (value) => setState(() => _toUnit = value),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: p.FilledButton.icon(
                        onPressed: _convertUnit,
                        icon: const DialIcon(Dial.swapHoriz),
                        label: Text(AppLocalizations.of(context).uiConvertUnit),
                      ),
                    ),
                    const SizedBox(width: 8),
                    p.IconButton(
                      tooltip: AppLocalizations.of(context).uiSwapUnits,
                      onPressed: () {
                        setState(() {
                          final tmp = _fromUnit;
                          _fromUnit = _toUnit;
                          _toUnit = tmp;
                        });
                        _convertUnit();
                      },
                      icon: const DialIcon(Dial.compareArrows),
                    ),
                  ],
                ),
                if (_unitResult != null) ...<Widget>[
                  const SizedBox(height: 12),
                  ResultCard(
                    label: AppLocalizations.of(context).uiResult,
                    value: _unitResult!,
                    onCopy: () => copyToClipboard(context, _unitResult!),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          FeatureCard(
            title: AppLocalizations.of(context).uiScientificConstantsLibrary,
            icon: Dial.science,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                for (final item in _constants)
                  WorkbenchChip(
                    avatar: CircleAvatar(
                      child: Text(
                        item.symbol,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    label: Text(
                      '${isZh ? item.nameZh : item.nameEn}: ${item.value}${item.unit.isEmpty ? '' : ' ${item.unit}'}',
                    ),
                    onPressed: () => copyToClipboard(context, item.value),
                  ),
              ],
            ),
          ),
          if (_error != null) ...<Widget>[
            const SizedBox(height: 16),
            ResultCard(value: '', error: _error),
          ],
        ],
      ),
    );
  }

  Widget _baseField(TextEditingController controller, String label) {
    return WorkbenchField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: TextInputType.number,
    );
  }

  Widget _unitDropdown(
    List<String> units,
    String value,
    String label,
    ValueChanged<String> onChanged,
  ) {
    return WorkbenchChoice<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: units
          .map(
            (unit) => WorkbenchOption<String>(value: unit, child: Text(unit)),
          )
          .toList(growable: false),
      onChanged: (next) {
        if (next != null) {
          onChanged(next);
        }
      },
    );
  }

  void _evaluateExact() {
    final source = _exactExpr.text.trim();
    if (source.isEmpty) {
      _showError(AppLocalizations.of(context).uiEnterAnExpression);
      return;
    }
    try {
      final exact = HighPrecisionDecimal.tryEvaluateExact(source);
      if (exact != null) {
        final numeric = double.tryParse(exact);
        final sym = numeric == null
            ? null
            : ExpressionIntelligence.recognizeExactForm(numeric);
        final display = sym == null ? exact : '$exact  (分数: $sym)';
        setState(() {
          _exactResult = display;
          _error = null;
        });
        recordCalculationHistory(
          ref,
          expression: source,
          result: display,
          backend: '高精度十进制',
        );
        return;
      }
      final val = ExpressionEngine.evaluate(source);
      if (!val.isFinite) {
        _showError(AppLocalizations.of(context).uiResultIsNotFinite);
        return;
      }
      final sym = ExpressionIntelligence.recognizeExactForm(val);
      final formatted = formatNumber(val, precision: 14);
      final display = sym == null ? formatted : '$formatted  (≈ $sym)';
      setState(() {
        _exactResult = display;
        _error = null;
      });
      recordCalculationHistory(
        ref,
        expression: source,
        result: display,
        backend: '高精度计算引擎',
      );
    } on FormatException catch (error) {
      _showError(error.message);
    }
  }

  void _convertBase() {
    final from = int.tryParse(_baseFrom.text.trim());
    final to = int.tryParse(_baseTo.text.trim());
    if (from == null || to == null) {
      _showError(AppLocalizations.of(context).uiBasesMustBeIntegers);
      return;
    }
    try {
      final value = DartComputation.convertBase(_baseInput.text, from, to);
      setState(() {
        _baseResult = value;
        _error = null;
      });
      recordCalculationHistory(
        ref,
        expression: '${_baseInput.text} ($from 进制 → $to 进制)',
        result: value,
        backend: 'Dart 计算引擎',
      );
    } on FormatException catch (error) {
      _showError(error.message);
    }
  }

  void _convertUnit() {
    final value = parseMathNumber(_unitValue.text);
    if (value == null) {
      _showError(AppLocalizations.of(context).uiEnterANumericValue);
      return;
    }
    try {
      final result = DartComputation.convertUnit(
        _category,
        _fromUnit,
        _toUnit,
        value,
      );
      final resultText = '${formatNumber(result, precision: 12)} $_toUnit';
      setState(() {
        _unitResult = resultText;
        _error = null;
      });
      recordCalculationHistory(
        ref,
        expression: '${_unitValue.text} $_fromUnit → $_toUnit',
        result: resultText,
        backend: 'Dart 计算引擎',
      );
    } on FormatException catch (error) {
      _showError(error.message);
    }
  }

  void _showError(String message) {
    setState(() {
      _error = message;
    });
  }
}
