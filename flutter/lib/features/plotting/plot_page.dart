import '../../core/ui/repair_strip.dart';
import '../../l10n/math_strings.dart';
import '../../core/ui/dial.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../core/compute/expression_intelligence.dart';
import '../../core/plot/interactive_plot_view.dart';
import '../../core/presets/preset_catalog.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';
import 'calculator_controller.dart';
import 'mixed_plot_panel.dart';
import 'plot_fullscreen_page.dart';
import 'plot_surface.dart';
import 'quick_input_panel.dart';

class _PlotPreset {
  const _PlotPreset(
    this.label,
    this.expression, [
    this.secondary,
    this.start = 0,
    this.end = 2 * 3.141592653589793,
  ]);

  final String label;
  final String expression;
  final String? secondary;
  final double start;
  final double end;
}

const _plotPresets = <String, List<_PlotPreset>>{
  'function': <_PlotPreset>[
    _PlotPreset('sin(x)', 'sin(x)'),
    _PlotPreset('cos(x)', 'cos(x)'),
    _PlotPreset('tan(x)', 'tan(x)'),
    _PlotPreset('x²', 'x^2'),
    _PlotPreset('x³', 'x^3'),
    _PlotPreset('sqrt(x)', 'sqrt(x)'),
    _PlotPreset('ln(x)', 'ln(x)'),
    _PlotPreset('log10(x)', 'log(x)'),
    _PlotPreset('exp(x)', 'exp(x)'),
    _PlotPreset('1/x', '1/x'),
    _PlotPreset('abs(x)', 'abs(x)'),
    _PlotPreset('sin(x)+cos(x)', 'sin(x)+cos(x)'),
    _PlotPreset('x·sin(x)', 'x*sin(x)'),
    _PlotPreset('damped sine', 'exp(-x)*sin(2*pi*x)'),
    _PlotPreset('x²/2-cos(x)', 'x^2/2-cos(x)'),
    _PlotPreset('factorial', 'x!'),
    _PlotPreset('floor(x)', 'floor(x)'),
    _PlotPreset('ceil(x)', 'ceil(x)'),
    _PlotPreset('x mod 1', 'x mod 1'),
    _PlotPreset('sin(x) mod 1', 'sin(x) mod 1'),
    _PlotPreset('3D paraboloid', 'x^2+y^2'),
    _PlotPreset('3D wave', 'sin(x)*cos(y)'),
    _PlotPreset('3D radial wave', 'sin(sqrt(x^2+y^2))'),
    _PlotPreset('FFT two tones', 'sin(2*pi*x)+0.5*sin(6*pi*x)'),
    _PlotPreset('FFT mixed tones', 'sin(5*x)+cos(10*x)'),
  ],
  'parametric': <_PlotPreset>[
    _PlotPreset('Circle', 'cos(x)', 'sin(x)'),
    _PlotPreset('Ellipse', '2*cos(x)', 'sin(x)'),
    _PlotPreset('Lissajous', 'sin(3*x+pi/2)', 'sin(2*x)'),
    _PlotPreset('Spiral', 'x*cos(x)', 'x*sin(x)', 0, 6 * 3.141592653589793),
    _PlotPreset('Cardioid', '2*cos(x)-cos(2*x)', '2*sin(x)-sin(2*x)'),
    _PlotPreset(
      'Heart',
      '16*sin(x)^3',
      '13*cos(x)-5*cos(2*x)-2*cos(3*x)-cos(4*x)',
    ),
    _PlotPreset('Astroid', '4*cos(x)^3', '4*sin(x)^3'),
    _PlotPreset('Hypotrochoid', '2*cos(x)+cos(2*x)', '2*sin(x)-sin(2*x)'),
    _PlotPreset(
      'Butterfly seed',
      'sin(x)*(exp(cos(x))-2*cos(4*x)-sin(x/12)^5)',
      'cos(x)*(exp(cos(x))-2*cos(4*x)-sin(x/12)^5)',
      0,
      12 * 3.141592653589793,
    ),
    _PlotPreset('Rose', 'cos(4*x)*cos(x)', 'cos(4*x)*sin(x)'),
  ],
  'polar': <_PlotPreset>[
    _PlotPreset('Circle', '1', null),
    _PlotPreset('Cardioid', '1+cos(x)', null),
    _PlotPreset('Rose 3', 'cos(3*x)', null),
    _PlotPreset('Rose 4', 'sin(4*x)', null),
    _PlotPreset('Clover', 'cos(2*x)', null),
    _PlotPreset('Spiral', 'x/(2*pi)', null, 0, 6 * 3.141592653589793),
    _PlotPreset('Archimedean spiral', 'x', null, 0, 6 * 3.141592653589793),
    _PlotPreset('Lemniscate', 'sqrt(abs(cos(2*x)))', null),
    _PlotPreset('Limacon', '1+0.5*cos(x)', null),
    _PlotPreset('Conchoid seed', '1/cos(x)', null),
    _PlotPreset('Butterfly', 'exp(sin(x))-2*cos(4*x)+sin((2*x-pi)/24)^5', null),
    _PlotPreset('Fermat spiral', 'sqrt(x)', null),
  ],
  'implicit': <_PlotPreset>[
    _PlotPreset('Circle', 'x^2+y^2-4'),
    _PlotPreset('Ellipse', 'x^2/9+y^2/4-1'),
    _PlotPreset('Hyperbola', 'x^2/4-y^2/4-1'),
    _PlotPreset('Parabola', 'y-x^2'),
    _PlotPreset('Saddle', 'x^2-y^2'),
    _PlotPreset('Astroid', 'x^2+y^2-1'),
    _PlotPreset('Lemniscate', '(x^2+y^2)^2-2*(x^2-y^2)'),
    _PlotPreset('Folium seed', 'x^3+y^3-3*x*y'),
  ],
  'surface': <_PlotPreset>[
    _PlotPreset('Paraboloid', 'x^2+y^2'),
    _PlotPreset('Saddle', 'x^2-y^2'),
    _PlotPreset('Gaussian', 'exp(-(x^2+y^2))'),
  ],
  'contour': <_PlotPreset>[
    _PlotPreset('Circle levels', 'x^2+y^2'),
    _PlotPreset('Paraboloid', 'x^2+y^2'),
    _PlotPreset('Saddle', 'x^2-y^2'),
    _PlotPreset('Gaussian', 'exp(-(x^2+y^2))'),
    _PlotPreset('Peaks seed', 'sin(x)*cos(y)'),
  ],
  'direction': <_PlotPreset>[
    _PlotPreset('Exponential growth', 'y'),
    _PlotPreset('Logistic', 'y*(1-y)'),
    _PlotPreset('Damped oscillator', 'y-x'),
    _PlotPreset('Lotka seed', 'x-y'),
    _PlotPreset('Slope field', 'sin(x)+cos(y)'),
    _PlotPreset('Linear field', 'x+y'),
    _PlotPreset('Cubic field', 'x^3-y'),
    _PlotPreset('Van der Pol seed', '(1-y^2)*x-y'),
  ],
  'vector': <_PlotPreset>[
    _PlotPreset('Rotation', '-y', 'x'),
    _PlotPreset('Sink', '-x', '-y'),
    _PlotPreset('Source', 'x', 'y'),
    _PlotPreset('Saddle', 'x', '-y'),
    _PlotPreset('Nonlinear swirl', 'y', '-x+x^3'),
  ],
};

/// Plot modes, in the order they are offered in the mode strip.
const _plotModes = <String>[
  'mixed',
  'function',
  'multi',
  'parametric',
  'polar',
  'implicit',
  'surface',
  'contour',
  'direction',
  'vector',
];

DialSymbol _modeIcon(String mode) => switch (mode) {
  'function' => Dial.timeline,
  'multi' => Dial.multilineChart,
  'parametric' => Dial.animation,
  'polar' => Dial.radar,
  'implicit' => Dial.gesture,
  'surface' => Dial.terrain,
  'contour' => Dial.layers,
  'direction' => Dial.linearScale,
  _ => Dial.explore,
};

class PlotPage extends ConsumerStatefulWidget {
  const PlotPage({super.key});

  @override
  ConsumerState<PlotPage> createState() => _PlotPageState();
}

class _PlotPageState extends ConsumerState<PlotPage> {
  late final TextEditingController _expressionController;
  late final TextEditingController _secondaryController;
  late final TextEditingController _xController;
  late final TextEditingController _parameterStartController;
  late final TextEditingController _parameterEndController;
  final Map<String, TextEditingController> _parameterControllers =
      <String, TextEditingController>{};
  final _plotSource = GlobalKey<FlightAnchorState>();
  final GlobalKey<InteractivePlotViewState> _plotViewKey =
      GlobalKey<InteractivePlotViewState>();
  List<String> _curveExpressions = <String>[];
  String? _selectedPreset;
  Map<String, List<_PlotPreset>> _availablePresets = _plotPresets;
  Timer? _autoEvaluateTimer;
  bool _mixedOpen = false;
  final _mixedSession = MixedPlotSession();
  final _modeDrafts =
      <String, (String, String, String, String, String, String)>{};

  static const _modeExamples = <String, (String, String)>{
    'function': ('sin(x)', ''),
    'multi': ('sin(x); cos(x)', ''),
    'parametric': ('cos(t)', 'sin(t)'),
    'polar': ('2 * cos(3 * theta)', ''),
    'implicit': ('x^2 + y^2 = 9', ''),
    'surface': ('sin(x) * cos(y)', ''),
    'contour': ('x^2 + y^2', ''),
    'direction': ('y * (1 - y)', ''),
    'vector': ('-y', 'x'),
  };

  void _switchMode(
    String value,
    CalculatorState state,
    CalculatorController controller,
  ) {
    if (value == 'mixed') {
      if (_mixedOpen) return;
      _autoEvaluateTimer?.cancel();
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() {
        _mixedOpen = true;
        _dockedQuickInputOpen = false;
      });
      return;
    }
    if (_mixedOpen) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() => _mixedOpen = false);
    }
    if (value == state.mode) return;
    _autoEvaluateTimer?.cancel();
    FocusManager.instance.primaryFocus?.unfocus();
    _modeDrafts[state.mode] = (
      state.mode == 'multi'
          ? _curveExpressions.join(';')
          : _expressionController.text,
      _secondaryController.text,
      _xController.text,
      _parameterStartController.text,
      _parameterEndController.text,
      state.mode == 'multi' ? _expressionController.text : '',
    );
    final example = _modeExamples[value]!;
    final draft =
        _modeDrafts[value] ??
        (example.$1, example.$2, '0', '0', (2 * math.pi).toString(), '');
    setState(() {
      _selectedPreset = null;
      _dockedQuickInputOpen = false;
      _dockedTarget = null;
      _dockedOnChanged = null;
      _dockedOnSubmit = null;
      _curveExpressions = value == 'multi'
          ? _splitCurves(draft.$1)
          : <String>[];
      _expressionController.text = value == 'multi' ? draft.$6 : draft.$1;
      _secondaryController.text = draft.$2;
      _xController.text = draft.$3;
      _parameterStartController.text = draft.$4;
      _parameterEndController.text = draft.$5;
    });
    controller.setMode(value);
    controller.setExpression(draft.$1);
    controller.setSecondaryExpression(draft.$2);
    controller.setX(draft.$3);
    if (value == 'parametric' || value == 'polar') {
      final start = parseMathNumber(draft.$4);
      final end = parseMathNumber(draft.$5);
      if (start != null && end != null && start < end) {
        controller.setParameterRange(start, end);
      }
    }
    unawaited(controller.evaluate());
  }

  bool _dockedQuickInputOpen = false;
  TextEditingController? _dockedTarget;
  ValueChanged<String>? _dockedOnChanged;
  VoidCallback? _dockedOnSubmit;

  List<String> _splitCurves(String expression) => expression
      .split(RegExp(r'[;\n]+'))
      .map((value) => value.trim())
      .where((value) => value.isNotEmpty)
      .toList(growable: false);

  void _syncParameterControllers(CalculatorState state, List<String> names) {
    final retained = names.toSet();
    final removed = _parameterControllers.keys
        .where((name) => !retained.contains(name))
        .toList(growable: false);
    for (final name in removed) {
      _parameterControllers.remove(name)?.dispose();
    }
    for (final name in names) {
      _parameterControllers.putIfAbsent(
        name,
        () => TextEditingController(
          text: (state.parameters[name] ?? 1).toString(),
        ),
      );
    }
  }

  /// Re-evaluates shortly after typing stops, when the user enabled
  /// auto-evaluation. Keeping it debounced avoids evaluating every keystroke on
  /// slower native backends.
  void _scheduleAutoEvaluate(CalculatorController controller) {
    if (!ref.read(appSettingsProvider).autoEvaluate) return;
    _autoEvaluateTimer?.cancel();
    _autoEvaluateTimer = Timer(const Duration(milliseconds: 520), () {
      if (!mounted) return;
      unawaited(controller.evaluate());
    });
  }

  void _addCurve(CalculatorController controller) {
    final expression = _expressionController.text.trim();
    if (expression.isEmpty) return;
    final curves = <String>[..._curveExpressions];
    if (!curves.contains(expression)) curves.add(expression);
    setState(() {
      _curveExpressions = curves;
      _expressionController.clear();
    });
    controller.setExpression(curves.join(';'));
    unawaited(controller.evaluate());
  }

  Future<void> _openQuickInput({
    required TextEditingController target,
    required ValueChanged<String> onChanged,
    required VoidCallback onSubmit,
  }) async {
    final layout = ref.read(appSettingsProvider).quickPanelLayout;
    final width = MediaQuery.sizeOf(context).width;
    final state = ref.read(calculatorControllerProvider);
    final sampleX = parseMathNumber(state.xText) ?? 0;

    // On desktop / wide tablet, dock the quick input panel non-modally beside
    // the workspace so the main input box, parameters, and canvas all remain
    // simultaneously editable and interactive.
    final canDock =
        width >= 960 &&
        (layout == QuickPanelLayout.automatic ||
            layout == QuickPanelLayout.sidePanel);
    if (canDock) {
      setState(() {
        if (_dockedQuickInputOpen && identical(_dockedTarget, target)) {
          _dockedQuickInputOpen = false;
        } else {
          _dockedQuickInputOpen = true;
          _dockedTarget = target;
          _dockedOnChanged = onChanged;
          _dockedOnSubmit = onSubmit;
        }
      });
      return;
    }

    await QuickInputPanel.show(
      context: context,
      target: target,
      onChanged: onChanged,
      onSubmit: onSubmit,
      layout: layout,
      mode: state.mode,
      sampleX: sampleX,
    );
  }

  void _removeCurve(String expression, CalculatorController controller) {
    final curves = <String>[..._curveExpressions]..remove(expression);
    setState(() => _curveExpressions = curves);
    controller.setExpression(curves.join(';'));
    unawaited(controller.evaluate());
  }

  void _updateParameterRange(CalculatorController controller) {
    final start = parseMathNumber(_parameterStartController.text);
    final end = parseMathNumber(_parameterEndController.text);
    if (start != null && end != null) {
      controller.setParameterRange(start, end);
    }
  }

  Future<void> _clearForm(CalculatorController controller) async {
    final settings = ref.read(appSettingsProvider);
    final current = ref.read(calculatorControllerProvider);
    if (settings.confirmReset && current.hasCurve) {
      final confirmed = await confirmWorkbench(
        context,
        title: AppLocalizations.of(context).uiClearThePlot,
        message: AppLocalizations.of(context)
            .uiTheCurrentExpressionCurvesAndMarkersWill,
        accept: AppLocalizations.of(context).uiReset,
        cancel: AppLocalizations.of(context).uiKeep,
      );
      if (!confirmed || !mounted) return;
    }
    controller.clear();
    for (final parameterController in _parameterControllers.values) {
      parameterController.dispose();
    }
    if (!mounted) return;
    setState(() {
      _curveExpressions = <String>[];
      _selectedPreset = null;
      _modeDrafts.clear();
      _dockedQuickInputOpen = false;
      _expressionController.text = 'sin(x)';
      _secondaryController.text = 'cos(x)';
      _xController.text = '0';
      _parameterStartController.text = '0.0';
      _parameterEndController.text = (2 * math.pi).toString();
      _parameterControllers.clear();
    });
    _plotViewKey.currentState?.resetView();
  }

  void _resetPlotView() {
    _plotViewKey.currentState?.resetView();
  }

  void _openFullscreenPlot() {
    final view = _plotViewKey.currentState;
    openWorkbench(
      context,
      '/plotting/fullscreen',
      anchor: _plotSource.currentState,
      fullscreen: (_) => PlotFullscreenPage(
        initialViewport: view?.viewport,
        initialZoom: view?.zoom ?? 1,
        initialPan: view?.pan ?? Offset.zero,
        initialYaw: view?.yaw ?? -.65,
        initialPitch: view?.pitch ?? .55,
      ),
    );
  }

  void _applyPreset(_PlotPreset preset, CalculatorController controller) {
    _expressionController.text = preset.expression;
    controller.setExpression(preset.expression);
    if (preset.secondary != null) {
      _secondaryController.text = preset.secondary!;
      controller.setSecondaryExpression(preset.secondary!);
    }
    _parameterStartController.text = preset.start.toString();
    _parameterEndController.text = preset.end.toString();
    controller.setParameterRange(preset.start, preset.end);
    setState(() => _selectedPreset = preset.label);
    unawaited(controller.evaluate());
  }

  @override
  void initState() {
    super.initState();
    final initial = ref.read(calculatorControllerProvider);
    _expressionController = TextEditingController(text: initial.expression);
    _secondaryController = TextEditingController(
      text: initial.secondaryExpression,
    );
    _xController = TextEditingController(text: initial.xText);
    _parameterStartController = TextEditingController(
      text: initial.parameterStart.toString(),
    );
    _parameterEndController = TextEditingController(
      text: initial.parameterEnd.toString(),
    );
    _loadPresetCatalog();
    // The page opens with a usable default expression; sampling it immediately
    // avoids an empty canvas on the first visit.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final current = ref.read(calculatorControllerProvider);
      if (current.hasCurve || current.isCalculating) return;
      unawaited(ref.read(calculatorControllerProvider.notifier).evaluate());
    });
  }

  Future<void> _loadPresetCatalog() async {
    try {
      final definitions = await PresetCatalog.load();
      final loaded = <String, List<_PlotPreset>>{};
      for (final entry in definitions.entries) {
        loaded[entry.key] = entry.value
            .map(
              (preset) => _PlotPreset(
                preset.label,
                preset.expression,
                preset.secondary,
                preset.start,
                preset.end,
              ),
            )
            .toList(growable: false);
      }
      if (mounted && loaded.isNotEmpty) {
        setState(() => _availablePresets = loaded);
      }
    } on FormatException {
      // The checked-in fallback keeps the plot page usable if an asset is
      // unavailable in a restricted embedding or during a partial install.
    } on FlutterError {
      // Same compatibility fallback for a missing asset bundle.
    }
  }

  @override
  void dispose() {
    _autoEvaluateTimer?.cancel();
    _mixedSession.dispose();
    _expressionController.dispose();
    _secondaryController.dispose();
    _xController.dispose();
    _parameterStartController.dispose();
    _parameterEndController.dispose();
    for (final controller in _parameterControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String _expressionLabel(BuildContext context, String mode) {
    return switch (mode) {
      'parametric' => AppLocalizations.of(context).uiXT,
      'polar' => AppLocalizations.of(context).uiRT,
      'implicit' ||
      'surface' ||
      'contour' ||
      'direction' => AppLocalizations.of(context).uiFXY1,
      'vector' => AppLocalizations.of(context).uiPXY,
      _ => AppLocalizations.of(context).expression,
    };
  }

  String? _hintForMode(String mode) => switch (mode) {
    'parametric' => 'cos(x)',
    'polar' => '1 + cos(x)',
    'implicit' => 'x^2 + y^2 - 4',
    'surface' || 'contour' => 'x^2 + y^2',
    'direction' => 'y * (1 - y)',
    'vector' => '-y',
    _ => 'sin(x)',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = SuperCalcDesignTokens.of(context);
    final settings = ref.watch(appSettingsProvider);
    final state = ref.watch(calculatorControllerProvider);
    final controller = ref.read(calculatorControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final presets = _availablePresets[state.mode] ?? const <_PlotPreset>[];
    final parameterNames = controller.parameterNames(
      expression: state.expression,
      secondary: state.mode == 'parametric' || state.mode == 'vector'
          ? state.secondaryExpression
          : '',
    );
    _syncParameterControllers(state, parameterNames);
    final screen = MediaQuery.sizeOf(context);
    final plotHeight = (screen.height * .44).clamp(240.0, 560.0).toDouble();
    final totalCount = state.points.length;

    final normalControls = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: tokens.cardGap),
        FeatureCard(
          title: AppLocalizations.of(context).expression,
          icon: Dial.functions,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (state.mode != 'function' &&
                  state.mode != 'multi') ...<Widget>[
                Text(
                  _expressionLabel(context, state.mode),
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
              ],
              if (state.mode == 'multi')
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final entry in _curveExpressions.asMap().entries)
                      WorkbenchChip(
                        avatar: CircleAvatar(
                          radius: 7,
                          backgroundColor: scheme.primary,
                        ),
                        label: Text(entry.value),
                        onDeleted: () => _removeCurve(entry.value, controller),
                      ),
                  ],
                )
              else ...<Widget>[
                _ExpressionField(
                  controller: _expressionController,
                  hint: _hintForMode(state.mode),
                  onChanged: (String value) {
                    if (state.mode != 'multi') controller.setExpression(value);
                    _scheduleAutoEvaluate(controller);
                  },
                  onSubmitted: controller.evaluate,
                  onQuickInput: () => _openQuickInput(
                    target: _expressionController,
                    onChanged: controller.setExpression,
                    onSubmit: controller.evaluate,
                  ),
                ),
                _InlineDiagnosticsStrip(
                  controller: _expressionController,
                  mode: state.mode,
                  sampleX: parseMathNumber(state.xText) ?? 0,
                  onApplyFix: (String fixed) {
                    _expressionController.value = TextEditingValue(
                      text: fixed,
                      selection: TextSelection.collapsed(offset: fixed.length),
                    );
                    controller.setExpression(fixed);
                    _scheduleAutoEvaluate(controller);
                  },
                ),
              ],
              if (state.mode == 'multi') ...<Widget>[
                const SizedBox(height: 8),
                _ExpressionField(
                  controller: _expressionController,
                  hint: _hintForMode(state.mode),
                  onChanged: (String value) =>
                      _scheduleAutoEvaluate(controller),
                  onSubmitted: () => _addCurve(controller),
                  onQuickInput: () => _openQuickInput(
                    target: _expressionController,
                    onChanged: (_) {},
                    onSubmit: () => _addCurve(controller),
                  ),
                  trailing: DialAction(
                    tooltip: AppLocalizations.of(context).uiAddCurve,
                    onPressed: () => _addCurve(controller),
                    icon: Dial.add,
                  ),
                ),
              ],
              if (state.mode == 'parametric' ||
                  state.mode == 'vector') ...<Widget>[
                const SizedBox(height: 10),
                _ExpressionField(
                  controller: _secondaryController,
                  hint: 'sin(x)',
                  label: AppLocalizations.of(context).uiYT,
                  onChanged: controller.setSecondaryExpression,
                  onSubmitted: controller.evaluate,
                  onQuickInput: () => _openQuickInput(
                    target: _secondaryController,
                    onChanged: controller.setSecondaryExpression,
                    onSubmit: controller.evaluate,
                  ),
                ),
              ],
              if (parameterNames.isNotEmpty) ...<Widget>[
                const SizedBox(height: 14),
                SectionHeader(
                  title: AppLocalizations.of(context).uiFreeParameters,
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: tokens.controlGap,
                  runSpacing: tokens.controlGap,
                  children: <Widget>[
                    for (final name in parameterNames)
                      SizedBox(
                        width: 148,
                        child: LabeledField(
                          label: name,
                          child: WorkbenchField(
                            controller: _parameterControllers[name],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                            onChanged: (String value) {
                              final parsed = double.tryParse(value);
                              if (parsed != null && parsed.isFinite) {
                                controller.setParameter(name, parsed);
                                _scheduleAutoEvaluate(controller);
                              }
                            },
                            decoration: const InputDecoration(hintText: '0'),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              if (state.mode == 'parametric' ||
                  state.mode == 'polar') ...<Widget>[
                const SizedBox(height: 14),
                FormRow(
                  children: <Widget>[
                    LabeledField(
                      label: AppLocalizations.of(context).uiParameterStart,
                      child: WorkbenchField(
                        controller: _parameterStartController,
                        onChanged: (_) => _updateParameterRange(controller),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: const InputDecoration(hintText: '0'),
                      ),
                    ),
                    LabeledField(
                      label: AppLocalizations.of(context).uiParameterEnd,
                      child: WorkbenchField(
                        controller: _parameterEndController,
                        onChanged: (_) => _updateParameterRange(controller),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: const InputDecoration(hintText: '2π'),
                      ),
                    ),
                  ],
                ),
              ],
              if (state.mode == 'function') ...<Widget>[
                const SizedBox(height: 14),
                LabeledField(
                  label: l10n.argumentX,
                  child: WorkbenchField(
                    controller: _xController,
                    onChanged: controller.setX,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(hintText: '0'),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: p.FilledButton.icon(
                      onPressed: state.isCalculating
                          ? null
                          : controller.evaluate,
                      icon: state.isCalculating
                          ? const SizedBox.square(
                              dimension: 18,
                              child: p.ActivityIndicator(size: 18),
                            )
                          : const DialIcon(Dial.autoGraph),
                      label: Text(l10n.evaluate),
                    ),
                  ),
                  const SizedBox(width: 10),
                  p.IconButton(
                    tooltip: l10n.clear,
                    onPressed: () => _clearForm(controller),
                    icon: const DialIcon(Dial.restartAlt),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: tokens.cardGap),
        FeatureCard(
          title: l10n.plotPreview,
          icon: Dial.showChart,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Semantics(
                label: l10n.accessibilityPlotSummary(
                  totalCount,
                  state.expression,
                ),
                child: FlightAnchor(
                  key: _plotSource,
                  identity: (state.mode, state.expression),
                  builder: (_) => SizedBox(
                    height: plotHeight,
                    child: PlotSurface(
                      viewKey: _plotViewKey,
                      borderRadius: BorderRadius.circular(tokens.cornerMedium),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  StatusPill(
                    icon: Dial.timeline,
                    label: state.contours.isNotEmpty
                        ? '${state.contours.length} ${AppLocalizations.of(context).uiLevels}'
                        : l10n.plotPoints(totalCount),
                  ),
                  if (state.sampleBudget > 0)
                    StatusPill(
                      icon: Dial.speed,
                      label: AppLocalizations.of(
                        context,
                      ).fractionCounter(state.sampleCount, state.sampleBudget),
                    ),
                  if (state.intersectionPoints.isNotEmpty)
                    StatusPill(
                      icon: Dial.radar,
                      label:
                          '${AppLocalizations.of(context).uiIntersections1}: '
                          '${state.intersectionPoints.length}',
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  DialAction(
                    key: const ValueKey('plot-zoom-out'),
                    tooltip: AppLocalizations.of(context).uiZoomOut,
                    onPressed: () =>
                        _plotViewKey.currentState?.zoomBy(1 / 1.25),
                    icon: Dial.remove,
                  ),
                  DialAction(
                    key: const ValueKey('plot-zoom-in'),
                    tooltip: AppLocalizations.of(context).uiZoomIn,
                    onPressed: () => _plotViewKey.currentState?.zoomBy(1.25),
                    icon: Dial.add,
                  ),
                  DialAction(
                    key: const ValueKey('plot-fit'),
                    tooltip: AppLocalizations.of(context).uiFitToCurve,
                    onPressed: () {
                      final fit = state.suggestedViewport;
                      if (fit != null) {
                        _plotViewKey.currentState?.setViewport(fit);
                      } else {
                        _resetPlotView();
                      }
                    },
                    icon: Dial.fitScreen,
                  ),
                  DialAction(
                    key: const ValueKey('plot-reset'),
                    tooltip: AppLocalizations.of(context).uiResetView,
                    onPressed: _resetPlotView,
                    icon: Dial.centerFocusStrong,
                  ),
                  p.FilledButton.icon(
                    key: const ValueKey('plot-fullscreen'),
                    onPressed: _openFullscreenPlot,
                    icon: const DialIcon(Dial.fullscreen),
                    label: Text(AppLocalizations.of(context).uiFullScreen),
                  ),
                  if (state.mode == 'multi')
                    p.TextButton.icon(
                      onPressed: state.isCalculating
                          ? null
                          : controller.findIntersections,
                      icon: const DialIcon(Dial.radar),
                      label: Text(
                        AppLocalizations.of(context).uiFindIntersections,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                AppLocalizations.of(context).curveControl(
                  settings.tapToMark
                      ? AppLocalizations.of(context).markerControl
                      : '',
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        SizedBox(height: tokens.cardGap),
        ResultCard(
          label: l10n.result,
          value: state.isCalculating
              ? l10n.computing
              : state.error ??
                    (state.value == null
                        ? l10n.noResult
                        : _formatResultWithExact(
                            state.value!,
                            settings.numberPrecision.digits,
                          )),
          error: state.error,
          onCopy: state.value == null
              ? null
              : () => copyToClipboard(
                  context,
                  formatNumber(
                    state.value!,
                    precision: settings.numberPrecision.digits,
                  ),
                ),
        ),
        SizedBox(height: tokens.cardGap),
        if (presets.isNotEmpty)
          FeatureCard(
            title: AppLocalizations.of(context).uiPresets,
            icon: Dial.autoAwesome,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                for (final preset in presets)
                  p.Chip(
                    label: _localizedPresetLabel(context, preset.label),
                    selected: _selectedPreset == preset.label,
                    onPressed: () => _applyPreset(preset, controller),
                  ),
              ],
            ),
          ),
        SizedBox(height: tokens.cardGap),
        if (state.markedPoints.isNotEmpty)
          FeatureCard(
            title: AppLocalizations.of(context).uiMarkers,
            icon: Dial.place,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                for (final entry in state.markedPoints.asMap().entries)
                  WorkbenchChip(
                    label: Text(
                      'M${entry.key + 1}: '
                      '(${entry.value.x.toStringAsPrecision(6)}, '
                      '${entry.value.y.toStringAsPrecision(6)})',
                    ),
                    onDeleted: () => controller.removeNearestMarkedPoint(
                      entry.value,
                      tolerance: double.infinity,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ModeStrip(
          mode: _mixedOpen ? 'mixed' : state.mode,
          onChanged: (value) => _switchMode(value, state, controller),
        ),
        if (_mixedOpen)
          MixedPlotPanel(session: _mixedSession)
        else
          normalControls,
      ],
    );

    final shortcuts = <ShortcutActivator, VoidCallback>{
      const SingleActivator(LogicalKeyboardKey.keyI, control: true): () =>
          _openQuickInput(
            target: _expressionController,
            onChanged: (String value) {
              if (state.mode != 'multi') controller.setExpression(value);
            },
            onSubmit: state.mode == 'multi'
                ? () => _addCurve(controller)
                : controller.evaluate,
          ),
      const SingleActivator(LogicalKeyboardKey.keyI, meta: true): () =>
          _openQuickInput(
            target: _expressionController,
            onChanged: (String value) {
              if (state.mode != 'multi') controller.setExpression(value);
            },
            onSubmit: state.mode == 'multi'
                ? () => _addCurve(controller)
                : controller.evaluate,
          ),
      const SingleActivator(LogicalKeyboardKey.enter, control: true):
          controller.evaluate,
      const SingleActivator(LogicalKeyboardKey.enter, meta: true):
          controller.evaluate,
      const SingleActivator(LogicalKeyboardKey.keyR, control: true):
          _resetPlotView,
      const SingleActivator(LogicalKeyboardKey.equal, control: true): () =>
          _plotViewKey.currentState?.zoomBy(1.25),
      const SingleActivator(LogicalKeyboardKey.minus, control: true): () =>
          _plotViewKey.currentState?.zoomBy(1 / 1.25),
    };

    final showDocked = _dockedQuickInputOpen && screen.width >= 960;
    final frame = FeaturePageFrame(
      title: l10n.plotting,
      icon: Dial.insights,
      subtitle: nextEraText(
        context,
        'Draw and explore equations, or mix geometry in one plot. Ctrl/Cmd + wheel zooms the preview.',
        '绘制各类方程，或在同一图中叠加解析几何。按住 Ctrl 或 Cmd 滚轮缩放预览。',
      ),
      child: body,
    );
    final page = InlineBack(
      active: showDocked,
      dismiss: () => setState(() => _dockedQuickInputOpen = false),
      builder: (context, progress) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: frame),
          if (showDocked)
            ClipRect(
              child: Align(
                widthFactor: 1 - progress * .92,
                alignment: AlignmentDirectional.centerStart,
                child: Opacity(
                  opacity: 1 - progress,
                  child: p.Surface(
                    color: scheme.surfaceContainerLow,
                    child: SizedBox(
                      width: math.min(430, screen.width * .36),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                          child: QuickInputPanel(
                            target: _dockedTarget ?? _expressionController,
                            onChanged:
                                _dockedOnChanged ?? controller.setExpression,
                            onSubmit: _dockedOnSubmit ?? controller.evaluate,
                            mode: state.mode,
                            sampleX: parseMathNumber(state.xText) ?? 0,
                            embedded: true,
                            onClose: () =>
                                setState(() => _dockedQuickInputOpen = false),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    if (!settings.keyboardShortcuts || _mixedOpen) return page;
    // The first route can start without a focused editor. Give shortcuts a
    // focus target without opening a keyboard or stealing focus from an editor.
    return CallbackShortcuts(
      bindings: shortcuts,
      child: Focus(autofocus: true, skipTraversal: true, child: page),
    );
  }
}

/// Horizontally scrollable mode selector.
///
/// Nine modes do not fit a `SegmentedButton` on a phone, and the adaptive
/// Material 3 Expressive chips keep every mode one tap away with a visible icon
/// instead of hiding them behind an overflow menu.
class _ModeStrip extends StatelessWidget {
  const _ModeStrip({required this.mode, required this.onChanged});

  final String mode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final labels = <String, String>{
      'mixed': nextEraText(context, 'Mixed plot', '大杂烩'),
      'function': AppLocalizations.of(context).uiYFX,
      'multi': AppLocalizations.of(context).uiMultiCurve,
      'parametric': AppLocalizations.of(context).uiParametric,
      'polar': AppLocalizations.of(context).uiPolar,
      'implicit': AppLocalizations.of(context).uiImplicit,
      'surface': AppLocalizations.of(context).ui3dSurface,
      'contour': AppLocalizations.of(context).uiContour,
      'direction': AppLocalizations.of(context).uiDirectionField,
      'vector': AppLocalizations.of(context).uiVectorField,
    };
    final chips = <Widget>[
      for (final value in _plotModes)
        p.Card(
          isSelected: value == mode,
          fillsSelection: true,
          shape: p.AppShape.full,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          onPressed: () => onChanged(value),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              DialIcon(_modeIcon(value), size: 18),
              const SizedBox(width: 8),
              Text(labels[value] ?? value),
            ],
          ),
        ),
    ];
    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }
}

/// Monospace expression field with a quick-input affordance.
class _ExpressionField extends StatelessWidget {
  const _ExpressionField({
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onQuickInput,
    this.hint,
    this.label,
    this.trailing,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;
  final VoidCallback onQuickInput;
  final String? hint;
  final String? label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return WorkbenchField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: (_) => onSubmitted(),
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.go,
      autocorrect: false,
      // `enableSuggestions: false` makes the Android engine report the field as
      // `TYPE_TEXT_VARIATION_VISIBLE_PASSWORD` (see TextInputPlugin: it ORs the
      // flag together with NO_SUGGESTIONS). MIUI/HyperOS treat that as a
      // password field and force the "secure keyboard", which cannot type
      // operators. Suggestions stay enabled; autocorrect stays off.
      enableSuggestions: true,
      // Word processors replace hyphens with en dashes and quotes with
      // typographic ones; both would break an expression.
      smartDashesType: SmartDashesType.disabled,
      smartQuotesType: SmartQuotesType.disabled,
      style: const TextStyle(fontFamily: 'monospace', fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            p.IconButton(
              tooltip: AppLocalizations.of(context).uiQuickInput,
              onPressed: onQuickInput,
              icon: const DialIcon(Dial.dialpad),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

String _formatResultWithExact(double value, int? precision) {
  final base = formatNumber(value, precision: precision);
  final exact = ExpressionIntelligence.recognizeExactForm(value);
  return exact == null ? base : '$base   (≈ $exact)';
}

String _localizedPresetLabel(BuildContext context, String label) =>
    AppLocalizations.of(context).presetTitle(label);

/// Real-time smart error correction & exact value preview strip directly
/// beneath the expression field on PlotPage.
class _InlineDiagnosticsStrip extends StatelessWidget {
  const _InlineDiagnosticsStrip({
    required this.controller,
    required this.mode,
    required this.sampleX,
    required this.onApplyFix,
  });

  final TextEditingController controller;
  final String mode;
  final double sampleX;
  final ValueChanged<String> onApplyFix;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isZh = Localizations.localeOf(context).languageCode == 'zh';

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        if (mode != 'multi' && mode != 'implicit') {
          final repair = inlineRepair(
            context,
            controller,
            mode: mode,
            sampleX: sampleX,
            onChanged: onApplyFix,
          );
          if (repair != null) return repair;
        }
        final analysis = ExpressionIntelligence.analyze(
          value.text,
          mode: mode,
          sampleX: sampleX,
        );
        if (analysis.isEmpty) return const SizedBox.shrink();
        if (analysis.isValid &&
            analysis.suggestions.isEmpty &&
            analysis.previewValue == null) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (analysis.isValid && analysis.previewValue != null)
                Text(
                  analysis.exactSymbolicPreview != null
                      ? '${AppLocalizations.of(context).uiLivePreview}: ${formatNumber(analysis.previewValue!, precision: 10)} (≈ ${analysis.exactSymbolicPreview})'
                      : '${AppLocalizations.of(context).uiLivePreview}: ${formatNumber(analysis.previewValue!, precision: 10)}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontFamily: 'monospace',
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (!analysis.isValid && analysis.errorMessage(isZh) != null)
                Text(
                  analysis.errorMessage(isZh)!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (analysis.suggestions.isNotEmpty) ...<Widget>[
                const SizedBox(height: 5),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: <Widget>[
                    for (final fix in analysis.suggestions.take(3))
                      WorkbenchChip(
                        avatar: DialIcon(
                          fix.fixedExpression.isNotEmpty
                              ? Dial.autoFixHigh
                              : Dial.warningAmber,
                          size: 15,
                          color: fix.severity == DiagnosticSeverity.error
                              ? scheme.onErrorContainer
                              : scheme.onTertiaryContainer,
                        ),
                        label: Text(
                          fix.title(isZh),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        tooltip: fix.reason(isZh),
                        backgroundColor:
                            fix.severity == DiagnosticSeverity.error
                            ? scheme.errorContainer
                            : scheme.tertiaryContainer,
                        onPressed: fix.fixedExpression.isNotEmpty
                            ? () => onApplyFix(fix.fixedExpression)
                            : null,
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
