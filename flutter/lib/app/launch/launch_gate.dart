import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/squircle_border.dart';

/// Startup animation shown while the first frame settles.
///
/// Google's platform splash (Android 12+ `windowSplashScreenAnimatedIcon`,
/// including the extended APK launch animation on newer releases) hands over to
/// this in-app brand moment. It is deliberately short (≈1 s), skippable on tap,
/// and collapses to a plain fade when the platform asks for reduced motion.
class LaunchGate extends StatefulWidget {
  const LaunchGate({required this.child, this.reduceMotion = false, super.key});

  final Widget child;
  final bool reduceMotion;

  @override
  State<LaunchGate> createState() => _LaunchGateState();
}

class _LaunchGateState extends State<LaunchGate> with TickerProviderStateMixin {
  late final AnimationController _mark = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 620),
  );
  late final AnimationController _exit = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final AnimationController _sheen = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  Timer? _handover;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    if (widget.reduceMotion) {
      _mark.value = 1;
      _handover = Timer(const Duration(milliseconds: 180), _dismiss);
    } else {
      _mark.forward();
      _sheen.forward();
      _handover = Timer(const Duration(milliseconds: 1080), _dismiss);
    }
  }

  @override
  void dispose() {
    _handover?.cancel();
    _mark.dispose();
    _exit.dispose();
    _sheen.dispose();
    super.dispose();
  }

  void _dismiss() {
    if (_dismissed || !mounted) return;
    _dismissed = true;
    if (widget.reduceMotion) {
      _exit.value = 1;
    } else {
      _exit.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: <Widget>[
        widget.child,
        AnimatedBuilder(
          animation: _exit,
          builder: (context, child) {
            final exit = _exit.value;
            if (exit >= 1) return const SizedBox.shrink();
            return Positioned.fill(
              child: IgnorePointer(
                ignoring: false,
                child: Opacity(
                  opacity: 1 - Curves.easeInCubic.transform(exit),
                  child: Transform.scale(
                    scale: 1 + exit * 0.06,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _dismiss,
                      child: _LaunchBackdrop(
                        scheme: scheme,
                        progress: _mark,
                        sheen: _sheen,
                        reduceMotion: widget.reduceMotion,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _LaunchBackdrop extends StatelessWidget {
  const _LaunchBackdrop({
    required this.scheme,
    required this.progress,
    required this.sheen,
    required this.reduceMotion,
  });

  final ColorScheme scheme;
  final AnimationController progress;
  final AnimationController sheen;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(-0.2, -0.4),
          radius: 1.2,
          colors: <Color>[
            scheme.primaryContainer.withValues(alpha: 0.55),
            scheme.surface,
          ],
        ),
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge(<Listenable>[progress, sheen]),
          builder: (context, child) {
            final t = Curves.easeOutCubic.transform(progress.value);
            final scale = reduceMotion ? 1.0 : 0.82 + 0.18 * t;
            // A small opacity floor keeps the very first frame from looking
            // like a blank screen before the mark starts drawing.
            final opacity = reduceMotion
                ? 1.0
                : (0.32 + 0.68 * (t * 1.6).clamp(0.0, 1.0));
            return Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _BrandMark(
                      scheme: scheme,
                      progress: t,
                      sheen: sheen.value,
                      reduceMotion: reduceMotion,
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'SuperCalculator',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.6,
                            color: scheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Next Era',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                        letterSpacing: 2.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({
    required this.scheme,
    required this.progress,
    required this.sheen,
    required this.reduceMotion,
  });

  final ColorScheme scheme;
  final double progress;
  final double sheen;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    // The mark starts as a circle and settles into the app's squircle, a nod to
    // the expressive shape-morph language used throughout the UI.
    final radius = 34 + 20 * (1 - progress);
    return SizedBox(
      width: 108,
      height: 108,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          DecoratedBox(
            decoration: ShapeDecoration(
              gradient: const LinearGradient(
                colors: <Color>[Color(0xff206551), Color(0xff08282e)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: SquircleBorder(radius: radius),
              shadows: <BoxShadow>[
                BoxShadow(
                  color: scheme.primary.withValues(alpha: 0.28),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const SizedBox(width: 108, height: 108),
          ),
          CustomPaint(
            size: const Size(108, 108),
            painter: _MarkPainter(
              color: const Color(0xffd4fce1),
              progress: progress,
              sheen: sheen,
              reduceMotion: reduceMotion,
            ),
          ),
        ],
      ),
    );
  }
}

/// The same 48-unit radical and equality strokes as the app icon.
class _MarkPainter extends CustomPainter {
  const _MarkPainter({
    required this.color,
    required this.progress,
    required this.sheen,
    required this.reduceMotion,
  });

  final Color color;
  final double progress;
  final double sheen;
  final bool reduceMotion;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 48, size.height / 48);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color
      ..strokeWidth = 4.7;
    final radical = Path()
      ..moveTo(8, 24)
      ..lineTo(13, 24)
      ..lineTo(18, 35)
      ..lineTo(25, 12)
      ..lineTo(39, 12);
    final metric = radical.computeMetrics().first;
    final t = reduceMotion ? 1.0 : progress.clamp(0.0, 1.0);
    canvas.drawPath(metric.extractPath(0, metric.length * t), paint);
    paint
      ..color = const Color(0xffffca7c).withValues(
        alpha: reduceMotion ? 1.0 : (.25 + .75 * sheen).clamp(0.0, 1.0),
      )
      ..strokeWidth = 4;
    canvas.drawLine(const Offset(28, 23), Offset(28 + 11 * t, 23), paint);
    canvas.drawLine(const Offset(25, 32), Offset(25 + 11 * t, 32), paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.sheen != sheen ||
      oldDelegate.color != color;
}
