import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ui/back_layers.dart';
import '../core/ui/flight.dart';
import '../features/calculus/calculus_page.dart';
import '../features/data_analysis/data_analysis_page.dart';
import '../features/equations/equations_page.dart';
import '../features/history/history_page.dart';
import '../features/home/home_page.dart';
import '../features/linear_algebra/linear_algebra_page.dart';
import '../features/ode/ode_page.dart';
import '../features/pocket/pocket_page.dart';
import '../features/plotting/plot_page.dart';
import '../features/settings/about_page.dart';
import '../features/settings/settings_page.dart';
import '../features/signals/signals_page.dart';
import '../features/statistics/statistics_page.dart';
import '../features/tools/advanced_tools_page.dart';
import '../features/tools/tools_page.dart';
import 'shell/app_shell.dart';

/// Builds the router for a cold start at [initialLocation].
///
/// The start page comes from the persisted settings, so a user who prefers the
/// plotting workbench lands there directly instead of seeing a redirect.
GoRouter createAppRouter({
  String initialLocation = '/home',
  WorkbenchBack? back,
}) {
  // Keep the real URL on Web, including a module opened from a card. Its
  // process-local origin is optional and never part of a shareable URL.
  GoRouter.optionURLReflectsImperativeAPIs = true;
  const tools = <String, Widget>{
    '/home': HomePage(),
    '/plotting': PlotPage(),
    '/calculus': DraftBoundary(child: CalculusPage()),
    '/equations': DraftBoundary(child: EquationsPage()),
    '/calculator': PocketPage(),
    '/ode': DraftBoundary(child: OdePage()),
    '/signals': DraftBoundary(child: SignalsPage()),
    '/data-analysis': DraftBoundary(child: DataAnalysisPage()),
    '/statistics': DraftBoundary(child: StatisticsPage()),
    '/linear-algebra': DraftBoundary(child: LinearAlgebraPage()),
    '/tools': DraftBoundary(child: ToolsPage()),
    '/advanced-tools': DraftBoundary(child: AdvancedToolsPage()),
    '/history': HistoryPage(),
    '/settings': SettingsPage(),
    '/settings/about': AboutPage(),
  };
  return GoRouter(
    initialLocation: initialLocation,
    observers: [if (back != null) back.root],
    routes: [
      ShellRoute(
        observers: [if (back != null) back.shell],
        pageBuilder: (context, state, child) => NoTransitionPage<void>(
          key: state.pageKey,
          child: AppShell(location: state.uri.path, child: child),
        ),
        routes: [
          for (final tool in tools.entries)
            GoRoute(
              path: tool.key,
              pageBuilder: (context, state) =>
                  workbenchPage(context, state, tool.value),
            ),
          GoRoute(path: '/sections', pageBuilder: sectionsPage),
        ],
      ),
    ],
  );
}

/// Default router used by tests and previews.
final GoRouter appRouter = createAppRouter();
