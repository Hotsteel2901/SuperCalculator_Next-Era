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
                ? nextEraText(context, 'SuperCalculator', '超级计算器')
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
              icon: const Icon(Icons.info_outline_rounded),
            ),
            p.IconButton(
              key: const ValueKey('home-settings'),
              tooltip: l10n.settings,
              onPressed: () => openWorkbench(context, '/settings'),
              icon: const Icon(Icons.tune_rounded),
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
                                      Icon(
                                        Icons.history_rounded,
                                        color: scheme.onSecondaryContainer,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              nextEraText(
                                                context,
                                                'History',
                                                '历史记录',
                                              ),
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
                                                  ? nextEraText(
                                                      context,
                                                      'Recent calculations',
                                                      '最近计算',
                                                    )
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
                                      Icon(
                                        Icons.arrow_forward_rounded,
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
                      title: nextEraText(context, 'Workbenches', '功能工作台'),
                      icon: Icons.widgets_rounded,
                      trailing: p.TextButton.icon(
                        onPressed: () => openWorkbench(context, '/sections'),
                        icon: const Icon(Icons.search_rounded),
                        label: Text(nextEraText(context, 'Find', '查找')),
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
                      nextEraText(
                        context,
                        'Ctrl+I / ⌘I · Quick input in Plotting',
                        'Ctrl+I / ⌘I · 在绘图工作台呼出快捷输入',
                      ),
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
                Icon(Icons.show_chart_rounded, color: c.onPrimary),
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
                        nextEraText(
                          context,
                          '2D · 3D · Polar',
                          '平面 · 三维 · 极坐标',
                        ),
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: c.onPrimary),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_outward_rounded, size: 20, color: c.onPrimary),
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
          leading: Icon(
            Icons.play_circle_outline_rounded,
            color: colors.primary,
          ),
          title: Text(nextEraText(context, 'Open last expression', '打开上次的表达式')),
          subtitle: Text(
            '${entry.expression} = ${entry.result}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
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
        nextEraText(context, 'Functions, polar, implicit, 3D', '函数、极坐标、3D'),
        Icons.show_chart_rounded,
        '/plotting',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.calculus,
        nextEraText(context, 'Derivatives and definite integrals', '导数与定积分'),
        Icons.functions_rounded,
        '/calculus',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        l10n.equations,
        nextEraText(context, 'Polynomial and linear systems', '多项式与线性方程组'),
        Icons.account_tree_rounded,
        '/equations',
        Theme.of(context).colorScheme.secondary,
      ),
      _FeatureCardData(
        l10n.ode,
        nextEraText(context, 'Euler, Heun, RK4, RKF45', '欧拉、Heun、RK4'),
        Icons.device_hub_rounded,
        '/ode',
        Theme.of(context).colorScheme.error,
      ),
      _FeatureCardData(
        l10n.signals,
        nextEraText(context, 'FFT, convolution, spectra', 'FFT、卷积、频谱'),
        Icons.graphic_eq_rounded,
        '/signals',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.dataAnalysis,
        nextEraText(context, 'Regression and interpolation', '回归与插值'),
        Icons.insights_rounded,
        '/data-analysis',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        l10n.statistics,
        nextEraText(context, 'Descriptive stats and histograms', '描述统计与直方图'),
        Icons.bar_chart_rounded,
        '/statistics',
        Theme.of(context).colorScheme.secondary,
      ),
      _FeatureCardData(
        l10n.linearAlgebra,
        nextEraText(context, 'Determinants, inverse, eigenvalues', '行列式、逆、特征值'),
        Icons.grid_4x4_rounded,
        '/linear-algebra',
        Theme.of(context).colorScheme.primary,
      ),
      _FeatureCardData(
        l10n.tools,
        nextEraText(context, 'Units, bases, finance', '单位、进制、财务'),
        Icons.build_rounded,
        '/tools',
        Theme.of(context).colorScheme.tertiary,
      ),
      _FeatureCardData(
        nextEraText(context, 'Advanced tools', '高级工具'),
        nextEraText(context, 'Complex numbers and distributions', '复数与概率分布'),
        Icons.science_rounded,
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
                              child: Icon(
                                item.icon,
                                color: item.color,
                                size: 22,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.north_east_rounded,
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
  final IconData icon;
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
      title: nextEraText(context, 'Quick calculation', '智能速算'),
      icon: Icons.bolt_rounded,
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
              hintText: nextEraText(context, 'Try 0.1 + 0.2', '试试 0.1 + 0.2'),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  p.IconButton(
                    tooltip: nextEraText(context, 'Quick input', '快捷输入面板'),
                    onPressed: () => QuickInputPanel.show(
                      context: context,
                      target: _controller,
                      onChanged: (_) {},
                      onSubmit: _sendToPlot,
                      layout: ref.read(appSettingsProvider).quickPanelLayout,
                    ),
                    icon: const Icon(Icons.dialpad_rounded),
                  ),
                  p.IconButton(
                    tooltip: nextEraText(context, 'Plot expression', '发送到绘图'),
                    onPressed: _sendToPlot,
                    icon: const Icon(Icons.show_chart_rounded),
                  ),
                ],
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) {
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
                    : isZh
                    ? '= $exactDecimal  (分数: $sym)'
                    : '= $exactDecimal  (fraction: $sym)';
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
                            ? nextEraText(context, 'Exact decimal', '高精度精确值')
                            : nextEraText(context, 'Result', '计算结果'),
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
                              avatar: Icon(
                                Icons.auto_fix_high_rounded,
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
