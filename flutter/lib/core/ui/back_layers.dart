import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

/// A navigator may report a current page even while a dialog from the parent
/// navigator obscures it. Track both stacks, including pageless popup routes.
class TopRouteObserver extends NavigatorObserver {
  Route<dynamic>? top;

  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    top = topRoute;
  }
}

/// One handler per app, not one per route: Flutter notifies *every* observer
/// that claims the gesture. A second claimant can otherwise pop two levels.
class WorkbenchBack extends WidgetsBindingObserver {
  final root = TopRouteObserver();
  final shell = TopRouteObserver();
  final _layers = <_InlineBackState>[];
  ModalRoute<dynamic>? _gesture;
  _InlineBackState? _local;
  bool reduceMotion = false;
  bool _committing = false;

  ModalRoute<dynamic>? get current {
    final outside = root.top;
    final inside = shell.top;
    final top = outside?.isFirst == true && inside?.isCurrent == true
        ? inside
        : outside;
    return top is ModalRoute<dynamic> && top.isCurrent ? top : null;
  }

  _InlineBackState? _localFor(ModalRoute<dynamic> route) {
    for (final layer in _layers.reversed) {
      if (layer.mounted && layer.widget.active && layer._route == route) {
        return layer;
      }
    }
    return null;
  }

  bool get busy =>
      _committing ||
      _gesture != null ||
      (root.navigator?.userGestureInProgress ?? false) ||
      (shell.navigator?.userGestureInProgress ?? false);

  // A first page in a nested navigator can still own an inline layer or a
  // protected form. go_router's normal canPop test need not see those.
  @override
  Future<bool> didPopRoute() async {
    if (busy) return true;
    final route = current;
    if (route == null) return false;
    if (route.popDisposition == RoutePopDisposition.doNotPop) {
      await route.navigator?.maybePop();
      return true;
    }
    return false;
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) {
    if (busy || reduceMotion || backEvent.isButtonEvent) return false;
    final route = current;
    if (route == null || route.animation?.isCompleted != true) return false;
    final local = _localFor(route);
    if (local != null) {
      _gesture = route;
      _local = local;
      local.preview(backEvent.progress);
      return true;
    }
    if (!route.popGestureEnabled ||
        route.popDisposition != RoutePopDisposition.pop) {
      return false;
    }
    _gesture = route;
    route.handleStartBackGesture(progress: _remaining(backEvent));
    return true;
  }

  // Never dismiss a route merely by reaching 100%; Android can still cancel.
  double _remaining(PredictiveBackEvent e) =>
      (1.0 - e.progress).clamp(.001, 1.0);

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent backEvent) {
    final route = _gesture;
    if (route == null || current != route) return;
    if (_local case final layer?) {
      if (_localFor(route) == layer) layer.preview(backEvent.progress);
    } else {
      route.handleUpdateBackGestureProgress(progress: _remaining(backEvent));
    }
  }

  @override
  void handleCancelBackGesture() => _end(false);

  @override
  void handleCommitBackGesture() => _end(true);

  void _end(bool commit) {
    final route = _gesture;
    final local = _local;
    _gesture = null;
    _local = null;
    if (route == null) return;
    final valid = commit && route == current;
    if (local != null) {
      if (!local.mounted) return;
      local.finish(valid && _localFor(route) == local);
      return;
    }
    final nav = route.navigator;
    if (nav == null || !nav.mounted) return;
    if (!valid || route.popDisposition != RoutePopDisposition.pop) {
      route.handleCancelBackGesture();
      return;
    }
    // TransitionRoute.handleCommitBackGesture restarts reverse from 1.0
    // for Material's phase animation. Our container already follows the route
    // controller, so pop once directly from its current value, without a jump.
    _committing = true;
    nav.pop();
    unawaited(
      route.completed.whenComplete(() {
        _committing = false;
        if (nav.mounted && nav.userGestureInProgress) nav.didStopUserGesture();
      }),
    );
  }
}

class BackScope extends InheritedWidget {
  const BackScope({super.key, required this.back, required super.child});
  final WorkbenchBack back;
  static WorkbenchBack? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<BackScope>()?.back;
  @override
  bool updateShouldNotify(BackScope oldWidget) => back != oldWidget.back;
}

/// In-place navigation (search, input history and the non-modal desktop pad)
/// gets its own preview, without mutating the page or editing controllers.
class InlineBack extends StatefulWidget {
  const InlineBack({
    super.key,
    required this.active,
    required this.dismiss,
    required this.builder,
  });
  final bool active;
  final VoidCallback dismiss;
  final Widget Function(BuildContext, double) builder;

  @override
  State<InlineBack> createState() => _InlineBackState();
}

class _InlineBackState extends State<InlineBack>
    with SingleTickerProviderStateMixin {
  late final _progress = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 160),
  );
  WorkbenchBack? _back;
  ModalRoute<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    final back = BackScope.maybeOf(context);
    if (_route == route && _back == back) return;
    _back?._layers.remove(this);
    _back = back;
    _route = route;
    _back?._layers.add(this);
  }

  @override
  void didUpdateWidget(InlineBack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) _progress.value = 0;
  }

  void preview(double progress) => _progress.value = progress.clamp(0.0, 1.0);
  void finish(bool commit) {
    if (commit) {
      _progress.value = 0;
      widget.dismiss();
    } else {
      _progress.animateBack(0, curve: Curves.easeOutCubic);
    }
  }

  @override
  void dispose() {
    _back?._layers.remove(this);
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: !widget.active,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop &&
          widget.active &&
          (_back == null || _back!._localFor(_route!) == this)) {
        widget.dismiss();
      }
    },
    child: AnimatedBuilder(
      animation: _progress,
      builder: (context, child) => widget.builder(context, _progress.value),
    ),
  );
}

Future<bool> confirmWorkbench(
  BuildContext context, {
  required String title,
  required String message,
  required String accept,
  String? cancel,
}) async {
  final reduced = MediaQuery.disableAnimationsOf(context);
  final value = await showGeneralDialog<bool>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    transitionDuration: reduced
        ? Duration.zero
        : const Duration(milliseconds: 240),
    pageBuilder: (dialog, animation, secondaryAnimation) => SafeArea(
      child: Center(
        child: p.AlertDialog(
          title: title,
          destructive: true,
          actions: [
            p.TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(
                cancel ?? MaterialLocalizations.of(dialog).cancelButtonLabel,
              ),
            ),
            p.TextButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(accept),
            ),
          ],
          child: Text(message),
        ),
      ),
    ),
    transitionBuilder: (context, a, secondary, child) {
      if (reduced) return child;
      return FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: a.drive(
            Tween<double>(
              begin: .88,
              end: 1,
            ).chain(CurveTween(curve: Curves.easeOutCubic)),
          ),
          child: child,
        ),
      );
    },
  );
  return value == true;
}

/// Protect route-local math controls which would be destroyed by a pop.
/// Live graph edits and auto-saved settings are not transient form drafts.
class DraftBoundary extends StatefulWidget {
  const DraftBoundary({required this.child, super.key});
  final Widget child;

  static void mark(BuildContext context, Object id, bool dirty) {
    context.findAncestorStateOfType<_DraftBoundaryState>()?.mark(id, dirty);
  }

  @override
  State<DraftBoundary> createState() => _DraftBoundaryState();
}

class _DraftBoundaryState extends State<DraftBoundary> {
  final _edits = <Object>{};
  bool _asking = false;

  void mark(Object id, bool dirty) {
    final clear = _edits.isEmpty;
    if (dirty) {
      _edits.add(id);
    } else {
      _edits.remove(id);
    }
    if (clear != _edits.isEmpty) setState(() {});
  }

  Future<void> _discard() async {
    final route = ModalRoute.of(context);
    if (_asking ||
        route == null ||
        !route.isCurrent ||
        BackScope.maybeOf(context)?._localFor(route) != null) {
      return;
    }
    _asking = true;
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final discard = await confirmWorkbench(
      context,
      title: zh ? '放弃本页输入？' : 'Discard these inputs?',
      message: zh
          ? '返回后，本页修改的数值将不再保留。'
          : 'The values edited on this page will be lost.',
      accept: zh ? '放弃' : 'Discard',
      cancel: zh ? '继续编辑' : 'Keep editing',
    );
    if (!mounted) return;
    _asking = false;
    if (!discard || !route.isCurrent) return;
    setState(_edits.clear);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && route.isCurrent && _edits.isEmpty) {
        if (route.isFirst) {
          SystemNavigator.pop();
        } else {
          Navigator.maybePop(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: _edits.isEmpty,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _edits.isNotEmpty) unawaited(_discard());
    },
    child: widget.child,
  );
}
