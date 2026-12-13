import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/icons/icons.dart' as g;
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/settings/app_settings.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';
import '../../l10n/generated/app_localizations.dart';

/// Keep a single keyed shell navigator in the same slot on both sides
/// of the breakpoint. This preserves scroll positions, edits and source boxes.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({required this.location, required this.child, super.key});
  final String location;
  final Widget child;
  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  bool? _expanded;

  void _select(String path) {
    final hub = BackScope.maybeOf(context);
    if (hub?.busy == true || widget.location == path) return;
    if (ref.read(appSettingsProvider).haptics) HapticFeedback.selectionClick();
    final stack = GoRouter.of(context)
        .routerDelegate
        .currentConfiguration
        .matches
        .last;
    if (stack is ShellRouteMatch &&
        stack.matches.length > 1 &&
        stack.matches[stack.matches.length - 2].matchedLocation == path) {
      if (hub != null) {
        hub.shell.navigator?.maybePop();
      } else {
        context.pop();
      }
      return;
    }
    openWorkbench(context, path);
  }

  @override
  Widget build(BuildContext context) {
    final all = _destinations(context);
    final selected = math.max(
      0,
      all.indexWhere(
        (d) =>
            d.path == widget.location ||
            widget.location.startsWith('${d.path}/'),
      ),
    );
    final compact = [
      ...all.take(4),
      _Destination(
        '/sections',
        Icons.grid_view_rounded,
        Icons.grid_view_rounded,
        nextEraText(context, 'More', '更多'),
        '',
        _NavGroup.utilities,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final rail = constraints.maxWidth >= 760;
        final wide = _expanded ?? constraints.maxWidth >= 1080;
        final sheet = widget.location == '/sections';
        final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
        return Scaffold(
          body: Row(
            children: [
              if (rail)
                p.Surface(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  child: p.NavigationSidebar(
                    destinations: [
                      for (final d in all)
                        p.SidebarDestination(glyph: d.glyph, label: d.label),
                    ],
                    selectedIndex: selected,
                    expanded: wide,
                    onToggle: () => setState(() => _expanded = !wide),
                    onSelected: (i) => _select(all[i].path),
                  ),
                )
              else
                const SizedBox.shrink(),
              Expanded(child: widget.child),
            ],
          ),
          bottomNavigationBar: rail || keyboard || constraints.maxHeight < 320
              ? null
              : p.NavigationDock(
                  destinations: [
                    for (final d in compact)
                      p.NavigationDockDestination(
                        glyph: d.glyph,
                        label: d.label,
                      ),
                  ],
                  selectedIndex: sheet ? 4 : math.min(selected, 4),
                  onSelected: (i) {
                    if (sheet && i == 4) {
                      BackScope.maybeOf(context)?.shell.navigator?.maybePop();
                    } else {
                      _select(compact[i].path);
                    }
                  },
                ),
        );
      },
    );
  }
}

/// Preserve the More sheet as an actual shell route underneath the selected
/// module. Popping the module reveals the same filter, row and scroll offset.
Page<void> sectionsPage(BuildContext context, GoRouterState state) {
  final reduce = MediaQuery.disableAnimationsOf(context);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    name: '/sections',
    opaque: false,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black38,
    transitionDuration: reduce
        ? Duration.zero
        : const Duration(milliseconds: 300),
    reverseTransitionDuration: reduce
        ? Duration.zero
        : const Duration(milliseconds: 240),
    transitionsBuilder: (context, animation, _, child) => reduce
        ? child
        : SlideTransition(
            position: animation.drive(
              Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.easeOutCubic)),
            ),
            child: child,
          ),
    child: const SectionsSheet(),
  );
}

class SectionsSheet extends StatefulWidget {
  const SectionsSheet({super.key});
  @override
  State<SectionsSheet> createState() => _SectionsSheetState();
}

class _SectionsSheetState extends State<SectionsSheet> {
  final _filter = TextEditingController();

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final items = _destinations(context);
    final query = _filter.text.toLowerCase().trim();
    final matches = items.where(
      (item) => '${item.label} ${item.description} ${item.path}'
          .toLowerCase()
          .contains(query),
    );
    return InlineBack(
      active: query.isNotEmpty,
      dismiss: () => setState(_filter.clear),
      builder: (context, progress) => Opacity(
        opacity: 1 - .25 * progress,
        child: SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: .93,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: AppCard(
                  color: colors.surfaceContainer,
                  padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              nextEraText(context, 'All sections', '所有功能'),
                              style: Theme.of(context).textTheme.titleLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          p.IconButton(
                            tooltip: MaterialLocalizations.of(context)
                                .closeButtonTooltip,
                            onPressed: () => Navigator.canPop(context)
                                ? Navigator.of(context).maybePop()
                                : context.go('/home'),
                            icon: const Icon(Icons.close_rounded),
                          ),
                        ],
                      ),
                      p.TextField(
                        key: const ValueKey('section-search'),
                        controller: _filter,
                        onChanged: (_) => setState(() {}),
                        decoration: p.InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: nextEraText(context, 'Find a tool', '查找工具'),
                          suffixIcon: query.isEmpty
                              ? null
                              : p.IconButton(
                                  tooltip: p.UiLocalizations.of(context)
                                      .clearSearch,
                                  onPressed: () => setState(_filter.clear),
                                  icon: const Icon(Icons.close_rounded),
                                ),
                          filled: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.maxWidth;
                            final cols =
                                width >= 500 &&
                                    MediaQuery.textScalerOf(context).scale(1) <
                                        1.5
                                ? 2
                                : 1;
                            return SingleChildScrollView(
                              child: Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  if (matches.isEmpty)
                                    Text(
                                      p.UiLocalizations.of(context)
                                          .noSearchResults,
                                    ),
                                  for (final d in matches)
                                    SizedBox(
                                      key: ValueKey('more:${d.path}'),
                                      width: (width - (cols - 1) * 10) / cols,
                                      child: ModuleLink(
                                        path: d.path,
                                        child: AppCard(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                          child: p.ListRow(
                                            padding: EdgeInsets.zero,
                                            leading: g.GlyphIcon(
                                              d.glyph,
                                              color: colors.primary,
                                            ),
                                            title: Text(
                                              d.label,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            subtitle: Text(
                                              d.description,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

List<_Destination> _destinations(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return <_Destination>[
    _Destination(
      '/home',
      Icons.home_outlined,
      Icons.home_rounded,
      l10n.home,
      nextEraText(context, 'Overview and shortcuts', '概览与快捷入口'),
      _NavGroup.workspace,
    ),
    _Destination(
      '/plotting',
      Icons.show_chart_outlined,
      Icons.show_chart_rounded,
      l10n.plotting,
      nextEraText(context, 'Functions, polar, 3D', '函数、极坐标、三维'),
      _NavGroup.workspace,
    ),
    _Destination(
      '/calculus',
      Icons.functions_outlined,
      Icons.functions_rounded,
      l10n.calculus,
      nextEraText(context, 'Derivatives and integrals', '导数与积分'),
      _NavGroup.workspace,
    ),
    _Destination(
      '/equations',
      Icons.account_tree_outlined,
      Icons.account_tree_rounded,
      l10n.equations,
      nextEraText(context, 'Solve and factor', '求解与因式分解'),
      _NavGroup.workspace,
    ),
    _Destination(
      '/ode',
      Icons.device_hub_outlined,
      Icons.device_hub_rounded,
      l10n.ode,
      nextEraText(context, 'Numerical ODE solvers', '数值常微分方程'),
      _NavGroup.analysis,
    ),
    _Destination(
      '/signals',
      Icons.graphic_eq_outlined,
      Icons.graphic_eq_rounded,
      l10n.signals,
      nextEraText(context, 'FFT and convolution', 'FFT 与卷积'),
      _NavGroup.analysis,
    ),
    _Destination(
      '/data-analysis',
      Icons.insights_outlined,
      Icons.insights_rounded,
      l10n.dataAnalysis,
      nextEraText(context, 'Regression and fitting', '回归与拟合'),
      _NavGroup.analysis,
    ),
    _Destination(
      '/statistics',
      Icons.bar_chart_outlined,
      Icons.bar_chart_rounded,
      l10n.statistics,
      nextEraText(context, 'Distributions and tests', '分布与检验'),
      _NavGroup.analysis,
    ),
    _Destination(
      '/linear-algebra',
      Icons.grid_4x4_outlined,
      Icons.grid_4x4_rounded,
      l10n.linearAlgebra,
      nextEraText(context, 'Matrices and vectors', '矩阵与向量'),
      _NavGroup.analysis,
    ),
    _Destination(
      '/tools',
      Icons.build_outlined,
      Icons.build_rounded,
      l10n.tools,
      nextEraText(context, 'Converters and finance', '换算与财务'),
      _NavGroup.utilities,
    ),
    _Destination(
      '/advanced-tools',
      Icons.science_outlined,
      Icons.science_rounded,
      nextEraText(context, 'Advanced', '高级'),
      nextEraText(context, 'Complex numbers and more', '复数与更多工具'),
      _NavGroup.utilities,
    ),
    _Destination(
      '/history',
      Icons.history_outlined,
      Icons.history_rounded,
      nextEraText(context, 'History', '历史'),
      nextEraText(context, 'Recent results and export', '最近结果与导出'),
      _NavGroup.utilities,
    ),
    _Destination(
      '/settings',
      Icons.settings_outlined,
      Icons.settings_rounded,
      l10n.settings,
      nextEraText(context, 'Theme, plot and behaviour', '主题、绘图与行为'),
      _NavGroup.settings,
    ),
  ];
}

enum _NavGroup { workspace, analysis, utilities, settings }

class _Destination {
  const _Destination(
    this.path,
    this.icon,
    this.selectedIcon,
    this.label,
    this.description,
    this.group,
  );

  final String path;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String description;
  final _NavGroup group;

  // Original strokes, on Prism's 24-point grid. Use the same glyphs in all
  // navigation modes instead of loading another icon font.
  g.Glyph get glyph => g.Glyph([
    g.GlyphPath(switch (path) {
      '/home' => 'M3 10L12 3L21 10V20H15V14H9V20H3Z',
      '/plotting' => 'M3 18C7 18 7 6 12 6S17 18 21 18M3 12H21',
      '/calculus' => 'M17 4C9 1 15 23 7 20M6 10H18',
      '/equations' => 'M4 8H20M4 16H20M16 3L8 21',
      '/ode' => 'M4 4V20H20M7 7C7 14 13 16 19 16',
      '/signals' => 'M3 10V14M7.5 6V18M12 3V21M16.5 8V16M21 10V14',
      '/data-analysis' => 'M4 4V20H20M7 15L11 9L15 12L20 5',
      '/statistics' => 'M4 19V13H8V19M10 19V5H14V19M16 19V9H20V19M3 19H21',
      '/linear-algebra' =>
        'M7 4H4V20H7M17 4H20V20H17M9 9H10M14 9H15M9 15H10M14 15H15',
      '/tools' => 'M3 8H20L15 3M21 16H4L9 21',
      '/advanced-tools' =>
        'M9 3H15M10 3V9L4 19Q3 21 6 21H18Q21 21 20 19L14 9V3M7 14H17',
      '/history' => 'M3 11A9 9 0 1 1 5 18M3 5V11H9M12 7V12L16 14',
      '/settings' => 'M4 6H8M12 6H20M4 12H14M18 12H20M4 18H6M10 18H20M10 4V8M16 10V14M8 16V20',
      _ => 'M4 4H10V10H4ZM14 4H20V10H14ZM4 14H10V20H4ZM14 14H20V20H14Z',
    }, role: g.GlyphRole.line),
  ]);
}
