import '../../core/ui/dial.dart';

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
    final settings = ref.watch(appSettingsProvider);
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
        Dial.gridView,
        Dial.gridView,
        AppLocalizations.of(context).uiMore,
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
        final glassDock =
            settings.liquidGlassDock &&
            !settings.highContrast &&
            !MediaQuery.disableAnimationsOf(context);
        return Scaffold(
          extendBody:
              glassDock &&
              !rail &&
              !keyboard &&
              constraints.maxHeight >= 320 &&
              widget.location != '/calculator',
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
          bottomNavigationBar:
              rail ||
                  keyboard ||
                  constraints.maxHeight < 320 ||
                  widget.location == '/calculator'
              ? null
              : p.LiquidGlassScope(
                  enabled: glassDock,
                  quality: p.LiquidGlassQuality.standard,
                  child: p.NavigationDock(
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
                              AppLocalizations.of(context).uiAllSections,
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
                            icon: const DialIcon(Dial.close),
                          ),
                        ],
                      ),
                      p.TextField(
                        key: const ValueKey('section-search'),
                        controller: _filter,
                        onChanged: (_) => setState(() {}),
                        decoration: p.InputDecoration(
                          prefixIcon: const DialIcon(Dial.search),
                          hintText: AppLocalizations.of(context).uiFindATool,
                          suffixIcon: query.isEmpty
                              ? null
                              : p.IconButton(
                                  tooltip: p.UiLocalizations.of(context)
                                      .clearSearch,
                                  onPressed: () => setState(_filter.clear),
                                  icon: const DialIcon(Dial.close),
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
      Dial.home,
      Dial.home,
      l10n.home,
      AppLocalizations.of(context).uiOverviewAndShortcuts,
      _NavGroup.workspace,
    ),
    _Destination(
      '/plotting',
      Dial.showChart,
      Dial.showChart,
      l10n.plotting,
      AppLocalizations.of(context).uiFunctionsPolar3d,
      _NavGroup.workspace,
    ),
    _Destination(
      '/calculus',
      Dial.functions,
      Dial.functions,
      l10n.calculus,
      AppLocalizations.of(context).uiDerivativesAndIntegrals,
      _NavGroup.workspace,
    ),
    _Destination(
      '/equations',
      Dial.accountTree,
      Dial.accountTree,
      l10n.equations,
      AppLocalizations.of(context).uiSolveAndFactor,
      _NavGroup.workspace,
    ),
    _Destination(
      '/calculator',
      Dial.calculate,
      Dial.calculate,
      l10n.pocket,
      l10n.pocketHint,
      _NavGroup.workspace,
    ),
    _Destination(
      '/ode',
      Dial.deviceHub,
      Dial.deviceHub,
      l10n.ode,
      AppLocalizations.of(context).uiNumericalOdeSolvers,
      _NavGroup.analysis,
    ),
    _Destination(
      '/signals',
      Dial.graphicEq,
      Dial.graphicEq,
      l10n.signals,
      AppLocalizations.of(context).uiFftAndConvolution,
      _NavGroup.analysis,
    ),
    _Destination(
      '/data-analysis',
      Dial.insights,
      Dial.insights,
      l10n.dataAnalysis,
      AppLocalizations.of(context).uiRegressionAndFitting,
      _NavGroup.analysis,
    ),
    _Destination(
      '/statistics',
      Dial.barChart,
      Dial.barChart,
      l10n.statistics,
      AppLocalizations.of(context).uiDistributionsAndTests,
      _NavGroup.analysis,
    ),
    _Destination(
      '/linear-algebra',
      Dial.grid4x4,
      Dial.grid4x4,
      l10n.linearAlgebra,
      AppLocalizations.of(context).uiMatricesAndVectors,
      _NavGroup.analysis,
    ),
    _Destination(
      '/tools',
      Dial.build,
      Dial.build,
      l10n.tools,
      AppLocalizations.of(context).uiConvertersAndFinance,
      _NavGroup.utilities,
    ),
    _Destination(
      '/advanced-tools',
      Dial.science,
      Dial.science,
      AppLocalizations.of(context).uiAdvanced,
      AppLocalizations.of(context).uiComplexNumbersAndMore,
      _NavGroup.utilities,
    ),
    _Destination(
      '/history',
      Dial.history,
      Dial.history,
      AppLocalizations.of(context).prefHistory,
      AppLocalizations.of(context).uiRecentResultsAndExport,
      _NavGroup.utilities,
    ),
    _Destination(
      '/settings',
      Dial.settings,
      Dial.settings,
      l10n.settings,
      AppLocalizations.of(context).uiThemePlotAndBehaviour,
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
  final DialSymbol icon;
  final DialSymbol selectedIcon;
  final String label;
  final String description;
  final _NavGroup group;

  g.Glyph get glyph => icon;
}
