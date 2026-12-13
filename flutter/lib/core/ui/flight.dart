import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import 'back_layers.dart';
import 'expressive/motion.dart';

/// The identity belongs to this *instance*, not a destination, expression,
/// title or builder index. Replacing a filtered row invalidates its old flight.
class FlightAnchor extends StatefulWidget {
  const FlightAnchor({
    required this.identity,
    required this.builder,
    super.key,
  });
  final Object identity;
  final WidgetBuilder builder;
  @override
  State<FlightAnchor> createState() => FlightAnchorState();
}

class FlightAnchorState extends State<FlightAnchor> {
  final _surface = GlobalKey();
  Object _incarnation = Object();
  bool _active = true;

  @override
  void deactivate() {
    // A removed list cell is still mounted until finalizeTree. Its element
    // must not be queried for a RenderObject in that intermediate frame.
    _active = false;
    super.deactivate();
  }

  @override
  void activate() {
    super.activate();
    _active = true;
  }

  @override
  void didUpdateWidget(FlightAnchor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.identity != oldWidget.identity) _incarnation = Object();
  }

  RenderRepaintBoundary? _boundary(Object incarnation) {
    if (!mounted || !_active || _incarnation != incarnation) return null;
    final box = _surface.currentContext?.findRenderObject();
    return box is RenderRepaintBoundary &&
            box.attached &&
            box.hasSize &&
            !box.size.isEmpty
        ? box
        : null;
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    key: _surface,
    child: Builder(builder: widget.builder),
  );
}

class ModuleLink extends StatelessWidget {
  const ModuleLink({
    required this.path,
    required this.child,
    this.identity,
    this.beforeOpen,
    super.key,
  });
  final String path;
  final Widget child;
  final Object? identity;
  final VoidCallback? beforeOpen;

  @override
  Widget build(BuildContext context) => FlightAnchor(
    identity: identity ?? path,
    builder: (source) => PressableScale(
      onTap: () => openWorkbench(source, path, beforeOpen: beforeOpen),
      pressedScale: .952,
      child: child,
    ),
  );
}

class _Origin {
  _Origin(this.state, this._incarnation);
  final FlightAnchorState state;
  final Object _incarnation;
  RenderRepaintBoundary? get boundary => state._boundary(_incarnation);

  static _Origin? from(BuildContext context, FlightAnchorState? anchor) {
    final state =
        anchor ?? context.findAncestorStateOfType<FlightAnchorState>();
    if (state == null || !state.mounted) return null;
    return _Origin(state, state._incarnation);
  }

  // Capture only the source, never a screenshot of the whole page. This keeps
  // the actual live plot, input focus, scroll controllers and GlobalKeys single.
  ui.Image? snapshot() {
    final box = boundary;
    if (box == null) return null;
    try {
      return box.toImageSync(
        pixelRatio: math.min(2, 960 / box.size.longestSide),
      );
    } catch (_) {
      // An unpainted or non-rasterizable surface still has a live rectangle.
      return null;
    }
  }
}

// Only an opaque, serializable number crosses go_router/restoration. A URL or
// restored session without its live source falls back to a normal transition.
final _origins = <String, _Origin>{};
int _serial = DateTime.now().millisecondsSinceEpoch;
final _pending = Expando<bool>();

Future<void> openWorkbench(
  BuildContext context,
  String path, {
  VoidCallback? beforeOpen,
  FlightAnchorState? anchor,
  WidgetBuilder? fullscreen,
}) async {
  final owner = ModalRoute.of(context);
  final nav = Navigator.of(context, rootNavigator: true);
  final back = BackScope.maybeOf(context);
  if (owner?.isCurrent != true ||
      _pending[nav] == true ||
      back?.busy == true ||
      (back?.root.top?.isFirst == false)) {
    return;
  }
  _pending[nav] = true;
  // Lock only until the push has been delivered. While the page is up the
  // originating route cannot be current; nested detail pushes must still work.
  WidgetsBinding.instance.addPostFrameCallback((_) => _pending[nav] = false);
  final reduce = _reduced(context);
  final source = reduce ? null : _Origin.from(context, anchor);
  final id = source == null ? null : 'surface:${++_serial}';
  if (id != null) _origins[id] = source!;
  final scale = SuperCalcDesignTokens.of(context).motionScale;
  beforeOpen?.call();
  FocusManager.instance.primaryFocus?.unfocus();
  try {
    if (fullscreen != null) {
      await nav.push<void>(
        PageRouteBuilder<void>(
          settings: RouteSettings(name: path),
          transitionDuration: _duration(400, reduce, scale),
          reverseTransitionDuration: _duration(320, reduce, scale),
          pageBuilder: (context, _, _) => fullscreen(context),
          transitionsBuilder: (context, animation, _, child) =>
              _flight(context, source, animation, child),
        ),
      );
    } else {
      await context.push<void>(path, extra: id);
    }
  } finally {
    if (id != null) _origins.remove(id);
  }
}

bool _reduced(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ||
    SuperCalcDesignTokens.of(context).motionScale == 0;

Duration _duration(int ms, bool reduce, double scale) =>
    reduce ? Duration.zero : Duration(milliseconds: (ms * scale).round());

Page<void> workbenchPage(
  BuildContext context,
  GoRouterState state,
  Widget page,
) {
  final source = _origins[state.extra];
  final reduce = _reduced(context);
  final scale = SuperCalcDesignTokens.of(context).motionScale;
  return CustomTransitionPage<void>(
    key: state.pageKey,
    name: state.uri.path,
    transitionDuration: _duration(source == null ? 240 : 400, reduce, scale),
    reverseTransitionDuration: _duration(
      source == null ? 190 : 320,
      reduce,
      scale,
    ),
    transitionsBuilder: (context, animation, _, child) =>
        _flight(context, source, animation, child),
    child: page,
  );
}

Widget _flight(
  BuildContext context,
  _Origin? source,
  Animation<double> animation,
  Widget child,
) {
  final page = p.Surface(
    color: Theme.of(context).colorScheme.surface,
    child: child,
  );
  if (_reduced(context)) return page;
  if (source == null) return FadeTransition(opacity: animation, child: page);
  return SharedFlight._(source, animation: animation, child: page);
}

class SharedFlight extends StatefulWidget {
  const SharedFlight._(
    this._source, {
    required this.animation,
    required this.child,
  });
  final _Origin _source;
  final Animation<double> animation;
  final Widget child;
  @override
  State<SharedFlight> createState() => _SharedFlightState();

  /// Only a still-live source can participate in the return flight.
  @visibleForTesting
  FlightAnchorState? get liveSource =>
      _source.boundary == null ? null : _source.state;
}

class _SharedFlightState extends State<SharedFlight> {
  ui.Image? _image;

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: widget.animation,
    child: widget.child,
    builder: (context, child) {
      final t = widget.animation.value;
      // A stale snapshot of a result, theme or window must never fly back.
      // Capture afresh on the next outgoing flight and free it while idle.
      if (t == 1) {
        _image?.dispose();
        _image = null;
      } else if (t > 0) {
        _image ??= widget._source.snapshot();
      }
      return _FlightSurface(
        source: widget._source,
        image: _image,
        progress: t,
        radius: SuperCalcDesignTokens.of(context).cornerLarge,
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: child!,
      );
    },
  );
}

/// Resolve both coordinate systems *after* layout on every painted frame.
/// A resize, rail expansion or scroll can move the origin without recreating
/// the route. An offscreen, recycled or removed row cannot claim another row.
class _FlightSurface extends SingleChildRenderObjectWidget {
  const _FlightSurface({
    required this.source,
    required this.progress,
    required this.image,
    required this.radius,
    required this.color,
    required super.child,
  });
  final _Origin source;
  final double progress, radius;
  final Color color;
  final ui.Image? image;

  @override
  RenderObject createRenderObject(BuildContext context) => _FlightBox(this);
  @override
  void updateRenderObject(BuildContext context, _FlightBox renderObject) {
    renderObject.config = this;
  }
}

class _FlightBox extends RenderProxyBox {
  _FlightBox(this._config);
  _FlightSurface _config;
  set config(_FlightSurface value) {
    _config = value;
    markNeedsPaint();
  }

  Rect? _origin() {
    final box = _config.source.boundary;
    if (box == null || size.isEmpty || box.owner != owner) return null;
    final bounds = Rect.fromPoints(
      globalToLocal(box.localToGlobal(Offset.zero)),
      globalToLocal(box.localToGlobal(box.size.bottomRight(Offset.zero))),
    );
    if (!bounds.isFinite ||
        bounds.isEmpty ||
        !bounds.overlaps(Offset.zero & size)) {
      return null;
    }
    return bounds;
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      _config.progress == 1 && super.hitTest(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) {
    final raw = _config.progress;
    if (raw >= 1) return super.paint(context, offset);
    if (raw <= 0 || child == null) return;
    final from = _origin();
    if (from == null) {
      context.pushOpacity(offset, (255 * raw).round(), super.paint);
      return;
    }
    // The same function of progress drives open, close, reversal and cancel;
    // never exchange curves on a direction change.
    final t = const Cubic(.32, .04, .17, 1).transform(raw);
    final rect = Rect.lerp(from, Offset.zero & size, t)!;
    final radius = Radius.circular(_config.radius * (1 - t));
    final fade = const Interval(.08, .56, curve: Curves.easeInOut).transform(t);
    final sourceAlpha =
        1 - const Interval(.02, .42, curve: Curves.easeOut).transform(t);
    context.pushClipRRect(
      needsCompositing,
      offset,
      rect,
      RRect.fromRectAndRadius(rect, radius),
      (context, origin) {
        final frame = rect.shift(origin);
        context.canvas.drawRect(frame, Paint()..color = _config.color);
        final image = _config.image;
        if (image != null && sourceAlpha > 0) {
          final original =
              Offset.zero &
              Size(image.width.toDouble(), image.height.toDouble());
          // Grow the card gently, never enlarge its lettering until it
          // covers an entire tall phone. The target follows the leading edge.
          final scale = math.min(
            frame.width / original.width,
            frame.height / original.height,
          );
          context.canvas.drawImageRect(
            image,
            original,
            Alignment.center.inscribe(original.size * scale, frame),
            Paint()
              ..color = Colors.white.withValues(alpha: sourceAlpha)
              ..filterQuality = FilterQuality.medium,
          );
        }
        if (fade > 0) {
          final scale = math.max(
            frame.width / size.width,
            frame.height / size.height,
          );
          final at = frame.topCenter - size.topCenter(Offset.zero) * scale;
          context.pushOpacity(at, (fade * 255).round(), (context, origin) {
            context.pushTransform(
              needsCompositing,
              origin,
              Matrix4.diagonal3Values(scale, scale, 1),
              super.paint,
            );
          });
        }
      },
      clipBehavior: Clip.antiAlias,
    );
  }
}
