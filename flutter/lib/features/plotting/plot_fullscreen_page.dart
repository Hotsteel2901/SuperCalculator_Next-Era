import '../../l10n/math_strings.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../core/plot/interactive_plot_view.dart';
import '../../core/plot/plot_viewport.dart';
import '../../core/settings/app_settings.dart';
import '../../core/settings/settings_labels.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import 'calculator_controller.dart';
import 'plot_surface.dart';

/// Secondary, immersive plot page.
///
/// Mirrors the native full-screen plot activity: the inline preview stays in
/// the scrollable form, and this page is opened explicitly to enlarge the plot
/// and keep interacting with it (markers, pinch zoom, pan, 3D rotation).
///
/// It embeds the same [PlotSurface] as the inline preview, so zooming in here
/// never loses the settings-driven behaviour (grid, stroke width, draw-in
/// animation, auto-resampling) or the marker interactions.
class PlotFullscreenPage extends ConsumerStatefulWidget {
  const PlotFullscreenPage({
    super.key,
    this.initialViewport,
    this.initialZoom = 1,
    this.initialPan = Offset.zero,
    this.initialYaw = -.65,
    this.initialPitch = .55,
  });

  final PlotViewport? initialViewport;
  final double initialZoom;
  final Offset initialPan;
  final double initialYaw;
  final double initialPitch;

  @override
  ConsumerState<PlotFullscreenPage> createState() => _PlotFullscreenPageState();
}

class _PlotFullscreenPageState extends ConsumerState<PlotFullscreenPage> {
  final GlobalKey<InteractivePlotViewState> _viewKey =
      GlobalKey<InteractivePlotViewState>();
  bool _showDetails = true;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calculatorControllerProvider);
    final settings = ref.watch(appSettingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    final compactHeight = MediaQuery.sizeOf(context).height < 420;
    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 48,
        leading: p.IconButton(
          icon: const DialIcon(Dial.arrowBack),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        titleSpacing: 4,
        title: Semantics(
          container: true,
          header: true,
          label: AppLocalizations.of(context).uiFullScreenPlot,
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(AppLocalizations.of(context).uiFullScreenPlot),
          ),
        ),
        actions: <Widget>[
          p.IconButton(
            tooltip: _showDetails
                ? AppLocalizations.of(context).hideDetails
                : AppLocalizations.of(context).showDetails,
            onPressed: () => setState(() => _showDetails = !_showDetails),
            icon: DialIcon(_showDetails ? Dial.layers : Dial.info),
          ),
          p.IconButton(
            tooltip: AppLocalizations.of(context).uiZoomOut,
            onPressed: () => _viewKey.currentState?.zoomBy(1 / 1.25),
            icon: const DialIcon(Dial.remove),
          ),
          p.IconButton(
            tooltip: AppLocalizations.of(context).uiZoomIn,
            onPressed: () => _viewKey.currentState?.zoomBy(1.25),
            icon: const DialIcon(Dial.add),
          ),
          p.IconButton(
            tooltip: AppLocalizations.of(context).uiResetView,
            onPressed: () => _viewKey.currentState?.resetView(),
            icon: const DialIcon(Dial.centerFocusStrong),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(tokens.pagePadding / 2),
          child: Column(
            children: <Widget>[
              Expanded(
                child: PlotSurface(
                  scrollZoom: true,
                  viewKey: _viewKey,
                  borderRadius: BorderRadius.circular(tokens.cornerLarge),
                  initialViewport: widget.initialViewport,
                  initialZoom: widget.initialZoom,
                  initialPan: widget.initialPan,
                  initialYaw: widget.initialYaw,
                  initialPitch: widget.initialPitch,
                ),
              ),
              if (_showDetails && !compactHeight) ...<Widget>[
                SizedBox(height: tokens.controlGap),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: <Widget>[
                    StatusPill(
                      icon: Dial.functions,
                      label: AppLocalizations.of(context).mathTerm(state.mode),
                    ),
                    StatusPill(
                      icon: Dial.timeline,
                      label: state.contours.isNotEmpty
                          ? '${state.contours.length} ${AppLocalizations.of(context).uiLevels}'
                          : AppLocalizations.of(context)
                                .plotSampleLabel(state.sampleCount),
                    ),
                    StatusPill(
                      icon: Dial.texture,
                      label: AppLocalizations.of(context).plotMesh(
                        plotResolutionLabel(context, settings.plotResolution),
                        meshDensityLabel(context, settings.meshDensity),
                      ),
                    ),
                    StatusPill(
                      icon: Dial.place,
                      label:
                          '${AppLocalizations.of(context).uiMarkers}: '
                          '${state.markedPoints.length}',
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
