import 'dart:math' as math;

import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Night-sky gradient with slowly twinkling stars.
///
/// The animation is cheap (one CustomPainter inside a RepaintBoundary),
/// stops automatically when the route is covered (TickerMode) or the app is
/// backgrounded, and is static when the system asks to reduce motion.
class CosmicBackground extends StatefulWidget {
  const CosmicBackground({required this.child, super.key, this.starCount = 70});

  final Widget child;
  final int starCount;

  @override
  State<CosmicBackground> createState() => _CosmicBackgroundState();
}

class _CosmicBackgroundState extends State<CosmicBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );
  late final List<_Star> _stars = _generate(widget.starCount);

  static List<_Star> _generate(int n) {
    final r = math.Random(42);
    return [
      for (var i = 0; i < n; i++)
        _Star(
          r.nextDouble(),
          r.nextDouble(),
          0.4 + r.nextDouble() * 1.3,
          r.nextDouble() * math.pi * 2,
          0.5 + r.nextDouble(),
        ),
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.backgroundTop, colors.backgroundBottom],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _StarPainter(_stars, _controller, colors.star),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _Star {
  const _Star(this.x, this.y, this.radius, this.phase, this.speed);

  final double x;
  final double y;
  final double radius;
  final double phase;
  final double speed;
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.stars, this.animation, this.color)
    : super(repaint: animation);

  final List<_Star> stars;
  final Animation<double> animation;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value * math.pi * 2;
    final paint = Paint();
    for (final s in stars) {
      final tw = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(t * s.speed + s.phase));
      paint.color = color.withValues(alpha: color.a * tw);
      canvas.drawCircle(
        Offset(s.x * size.width, s.y * size.height),
        s.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_StarPainter old) =>
      old.color != color || old.stars != stars;
}
