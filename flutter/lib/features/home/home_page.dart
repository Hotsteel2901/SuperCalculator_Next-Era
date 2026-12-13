import '../../l10n/math_strings.dart';
import '../../core/ui/dial.dart';

import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../core/compute/expression_intelligence.dart';
import '../../core/history/history_repository.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/expressive/motion.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';
import '../../core/ui/prism_field.dart';
import '../../core/ui/repair_strip.dart';
import '../../l10n/generated/app_localizations.dart';
import '../plotting/calculator_controller.dart';
import '../plotting/quick_input_panel.dart';

/// Dashboard that surfaces the most useful entry points, the current theme
/// source and the latest calculation instead of a static feature list.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = SuperCalcDesignTokens.of(context);
    final scheme = Theme.of(context).colorScheme;
    final history = ref.watch(calculationHistoryProvider);
    return CustomScrollView(
      key: const PageStorageKey('dashboard'),
      slivers: [
        SliverAppBar(
          pinned: true,
          toolbarHeight: 66,
          titleSpacing: 18,
          title: Text(
            MediaQuery.sizeOf(context).width < 370 ||
                    MediaQuery.textScalerOf(context).scale(1) > 1.2
                ? AppLocalizations.of(context).uiSupercalculator
                : l10n.appTitle,
            style: Theme.of(context).textTheme.titleLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            p.IconButton(
              key: const ValueKey('home-about'),
              tooltip: l10n.about,
              onPressed: () => openWorkbench(context, '/settings/about'),
              icon: const DialIcon(Dial.info),
            ),
            p.IconButton(
              key: const ValueKey('home-settings'),
              tooltip: l10n.settings,
              onPressed: () => openWorkbench(context, '/settings'),
              icon: const DialIcon(Dial.tune),
            ),
            const SizedBox(width: 6),
          ],
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width < 600 ? 14 : 24,
          ),
          sliver: SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1260),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    ModuleLink(
                      key: const ValueKey('pocket-card'),
                      path: '/calculator',
                      child: AppCard(
                        color: scheme.primaryContainer,
                        border: false,
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            DialIcon(
                              Dial.calculate,
                              size: 30,
                              color: scheme.onPrimaryContainer,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.pocket,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: scheme.onPrimaryContainer,
                                        ),
                                  ),
                                  Text(
                                    l10n.pocketHint,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: scheme.onPrimaryContainer,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            DialIcon(
                              Dial.arrowForward,
                              color: scheme.onPrimaryContainer,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FlightAnchor(
                      identity: 'quick-calc',
                      builder: (_) => const _QuickCalcCard(),
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final single = constraints.maxWidth < 480;
                        final mainWidth = single
                            ? constraints.maxWidth
                            : (constraints.maxWidth - 12) * .60;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            SizedBox(
                              width: mainWidth,
                              child: _PlotLink(label: l10n.openPlotter),
                            ),
                            SizedBox(
                              width: single
                                  ? constraints.maxWidth
                                  : constraints.maxWidth - mainWidth - 12,
                              child: ModuleLink(
                                key: const ValueKey('history-card'),
                                path: '/history',
                                child: AppCard(
                                  padding: const EdgeInsets.all(16),
                                  color: scheme.secondaryContainer,
                                  child: Row(
                                    children: [
                                      DialIcon(
                                        Dial.history,
                                        color: scheme.onSecondaryContainer,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              AppLocalizations.of(context)
                                                  .uiHistory,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: scheme
                                                        .onSecondaryContainer,
                                                  ),
                                            ),
                                            Text(
                                              history.isEmpty
                                                  ? AppLocalizations.of(context)
                                                        .uiRecentCalculations
                                                  : '${history.length} · ${history.first.result}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: scheme
                                                        .onSecondaryContainer,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ],
                                        ),
                                      ),
                                      DialIcon(
                                        Dial.arrowForward,
                                        size: 18,
                                        color: scheme.onSecondaryContainer,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    SectionHeader(
                      title: AppLocalizations.of(context).uiWorkbenches,
                      icon: Dial.widgets,
                      trailing: p.TextButton.icon(
                        onPressed: () => openWorkbench(context, '/sections'),
                        icon: const DialIcon(Dial.search),
                        label: Text(AppLocalizations.of(context).uiFind),
                      ),
                    ),
                    _FeatureGrid(tokens: tokens),
                    // A plot can record the first history item while the
                    // dashboard is covered. Never insert it above a live
                    // module anchor or shift the user's scroll position.
                    if (history.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _ContinueCard(entry: history.first),
                    ],
                    const SizedBox(height: 20),
                    Text(
                      AppLocalizations.of(context).uiCtrlIIQuickInputInPlotting,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The graph motif is decorative. The live plotting workbench remains the
/// calculator's only sampling surface; the shortcut never inserts demo data.
class _PlotLink extends StatelessWidget {
  const _PlotLink({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return ModuleLink(
      key: const ValueKey('plot-card'),
      path: '/plotting',
      child: AppCard(
        padding: EdgeInsets.zero,
        color: c.primary,
        child: CustomPaint(
          painter: _Wave(c.onPrimary),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                DialIcon(Dial.showChart, color: c.onPrimary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: c.onPrimary),
                      ),
                      Text(
                        AppLocalizations.of(context).ui2d3dPolar,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: c.onPrimary),
                      ),
                    ],
                  ),
                ),
                DialIcon(Dial.arrowOutward, size: 20, color: c.onPrimary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Wave extends CustomPainter {
  const _Wave(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = color.withValues(alpha: .17);
    for (var i = 0; i < 5; i++) {
      final path = Path();
      for (var j = 0; j <= 100; j++) {
        final t = j / 100;
        final x = size.width * (.36 + .64 * t);
        final y =
            size.height * (.68 + .55 * math.sin(t * 6 + i * .15) + .045 * i);
        if (j == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, ink);
    }
  }

  @override
  bool shouldRepaint(_Wave oldDelegate) => color != oldDelegate.color;
}

class _ContinueCard extends ConsumerWidget {
  const _ContinueCard({required this.entry});
  final HistoryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final separator = entry.expression.indexOf(': ');
    final value = separator < 0
        ? entry.expression
        : entry.expression.substring(separator + 2);
    return ModuleLink(
      identity: entry,
      key: const ValueKey('recent-expression'),
      path: '/plotting',
      beforeOpen: () {
        final controller = ref.read(calculatorControllerProvider.notifier);
        controller.setMode('function');
        controller.setExpression(value);
      },
      child: AppCard(
        padding: const EdgeInsets.all(14),
        child: p.ListRow(
          padding: EdgeInsets.zero,
          minHeight: 48,
          leading: DialIcon(Dial.playCircle, color: colors.primary),
          title: Text(AppLocalizations.of(context).uiOpenLastExpression),
          subtitle: Text(
            '${AppLocalizations.of(context).historyTitle(entry.expression)} = ${AppLocalizations.of(context).mathOutput(entry.result)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const DialIcon(Dial.chevronRight),
        ),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.tokens});

  final SuperCalcDesignTokens tokens;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final features = <_FeatureCardData>[
      _FeatureCardData(
        l10n.plotting,
        AppLocalizations.of(context).uiFunctionsPolarImplicit3d,
        Dial.showChart,
        '/plotting',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.calculus,
        AppLocalizations.of(context).uiDerivativesAndDefiniteIntegrals,
        Dial.functions,
        '/calculus',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        l10n.equations,
        AppLocalizations.of(context).uiPolynomialAndLinearSystems,
        Dial.accountTree,
        '/equations',
        Theme.of(context).colorScheme.secondary,
      ),
      _FeatureCardData(
        l10n.ode,
        AppLocalizations.of(context).uiEulerHeunRk4Rkf45,
        Dial.deviceHub,
        '/ode',
        Theme.of(context).colorScheme.error,
      ),
      _FeatureCardData(
        l10n.signals,
        AppLocalizations.of(context).uiFftConvolutionSpectra,
        Dial.graphicEq,
        '/signals',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.dataAnalysis,
        AppLocalizations.of(context).uiRegressionAndInterpolation,
        Dial.insights,
        '/data-analysis',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        l10n.statistics,
        AppLocalizations.of(context).uiDescriptiveStatsAndHistograms,
        Dial.barChart,
        '/statistics',
        Theme.of(context).colorScheme.secondary,
      ),
      _FeatureCardData(
        l10n.linearAlgebra,
        AppLocalizations.of(context).uiDeterminantsInverseEigenvalues,
        Dial.grid4x4,
        '/linear-algebra',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.tools,
        AppLocalizations.of(context).uiUnitsBasesFinance,
        Dial.build,
        '/tools',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        AppLocalizations.of(context).uiAdvancedTools,
        AppLocalizations.of(context).uiComplexNumbersAndDistributions,
        Dial.science,
        '/advanced-tools',
        Theme.of(context).colorScheme.secondary,
      ),
    ];

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final textScale = MediaQuery.textScalerOf(context).scale(1);
        final columns = (constraints.maxWidth / (158 * textScale.clamp(1, 1.8)))
            .floor()
            .clamp(1, 5);
        final gap = math.min(tokens.cardGap, 12.0);
        Widget tile(int i) {
          final item = features[i];
          return Padding(
            key: ValueKey(item.path),
            padding: EdgeInsetsDirectional.only(
              start: i % columns == 0 ? 0 : gap / 2,
              end: i % columns == columns - 1 ? 0 : gap / 2,
              bottom: gap,
            ),
            child: StaggeredEntry(
              index: i,
              step: const Duration(milliseconds: 18),
              child: ModuleLink(
                key: ValueKey('module:${item.path}'),
                path: item.path,
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          p.Surface(
                            color: item.color.withValues(alpha: .12),
                            shape: p.AppShape.all(13),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: DialIcon(
                                item.icon,
                                color: item.color,
                                size: 22,
                              ),
                            ),
                          ),
                          const Spacer(),
                          DialIcon(
                            Dial.northEast,
                            size: 16,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.intrinsicHeight,
          children: [
            for (var start = 0; start < features.length; start += columns)
              TableRow(
                children: [
                  for (var i = start; i < start + columns; i++)
                    i < features.length ? tile(i) : const SizedBox.shrink(),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _FeatureCardData {
  const _FeatureCardData(
    this.label,
    this.description,
    this.icon,
    this.path,
    this.color,
  );

  final String label;
  final String description;
  final DialSymbol icon;
  final String path;
  final Color color;
}

/// Instant smart scientific calculator embedded right on the Home dashboard:
/// supports high-precision decimals (`0.1 + 0.2 = 0.3`), implicit
/// multiplication, exact fraction/π recognition, real-time error correction,
/// and one-tap jump to the plotting workbench.
class _QuickCalcCard extends ConsumerStatefulWidget {
  const _QuickCalcCard();

  @override
  ConsumerState<_QuickCalcCard> createState() => _QuickCalcCardState();
}

class _QuickCalcCardState extends ConsumerState<_QuickCalcCard> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendToPlot() {
    final expr = _controller.text.trim();
    if (expr.isEmpty) return;
    final calc = ref.read(calculatorControllerProvider.notifier);
    calc.setMode('function');
    calc.setExpression(expr);
    openWorkbench(context, '/plotting');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isZh = Localizations.localeOf(context).languageCode == 'zh';

    return FeatureCard(
      title: AppLocalizations.of(context).uiQuickCalculation,
      icon: Dial.bolt,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          WorkbenchField(
            key: const ValueKey('quick-expression'),
            controller: _controller,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            autocorrect: false,
            enableSuggestions: true,
            smartDashesType: SmartDashesType.disabled,
            smartQuotesType: SmartQuotesType.disabled,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 16),
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context).uiTry0102,
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  p.IconButton(
                    tooltip: AppLocalizations.of(context).uiQuickInput1,
                    onPressed: () => QuickInputPanel.show(
                      context: context,
                      target: _controller,
                      onChanged: (_) {},
                      onSubmit: _sendToPlot,
                      layout: ref.read(appSettingsProvider).quickPanelLayout,
                    ),
                    icon: const DialIcon(Dial.dialpad),
                  ),
                  p.IconButton(
                    tooltip: AppLocalizations.of(context).uiPlotExpression,
                    onPressed: _sendToPlot,
                    icon: const DialIcon(Dial.showChart),
                  ),
                ],
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) {
              final repair = inlineRepair(context, _controller);
              if (repair != null) return repair;
              final text = value.text.trim();
              if (text.isEmpty) return const SizedBox.shrink();

              final exactDecimal = HighPrecisionDecimal.tryEvaluateExact(text);
              final analysis = ExpressionIntelligence.analyze(text);

              String? resultLine;
              if (exactDecimal != null) {
                final numVal = double.tryParse(exactDecimal);
                final sym = numVal == null
                    ? null
                    : ExpressionIntelligence.recognizeExactForm(numVal);
                resultLine = sym == null
                    ? '= $exactDecimal'
                    : AppLocalizations.of(context)
                          .resultFraction(exactDecimal, sym);
              } else if (analysis.isValid && analysis.previewValue != null) {
                final formatted = formatNumber(
                  analysis.previewValue!,
                  precision: 12,
                );
                resultLine = analysis.exactSymbolicPreview == null
                    ? '= $formatted'
                    : '= $formatted  (≈ ${analysis.exactSymbolicPreview})';
              }

              return Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (resultLine != null)
                      ResultCard(
                        label: exactDecimal != null
                            ? AppLocalizations.of(context).uiExactDecimal
                            : AppLocalizations.of(context).uiResult1,
                        value: resultLine,
                        onCopy: () => copyToClipboard(
                          context,
                          resultLine!.replaceFirst('= ', ''),
                        ),
                      )
                    else if (!analysis.isValid &&
                        analysis.errorMessage(isZh) != null)
                      Text(
                        analysis.errorMessage(isZh)!,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: scheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (analysis.suggestions.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: <Widget>[
                          for (final fix in analysis.suggestions.take(3))
                            WorkbenchChip(
                              avatar: DialIcon(
                                Dial.autoFixHigh,
                                size: 15,
                                color: scheme.onTertiaryContainer,
                              ),
                              label: Text(fix.title(isZh)),
                              backgroundColor: scheme.tertiaryContainer,
                              onPressed: fix.fixedExpression.isNotEmpty
                                  ? () {
                                      _controller.value = TextEditingValue(
                                        text: fix.fixedExpression,
                                        selection: TextSelection.collapsed(
                                          offset: fix.fixedExpression.length,
                                        ),
                                      );
                                    }
                                  : null,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
