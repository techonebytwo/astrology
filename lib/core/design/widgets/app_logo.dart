import 'dart:math' as math;

import 'package:jathagam/core/design/colors.dart';
import 'package:material_ui/material_ui.dart';

/// Original logo: an eight-petal lotus cradling a four-point star.
/// [progress] (0..1) drives the reveal animation on the splash screen.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96, this.progress = 1});

  final double size;
  final double progress;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: LogoPainter(progress)),
    ),
  );
}

class LogoPainter extends CustomPainter {
  LogoPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final petals = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = Brand.saffronGold;
    final glow = Paint()
      ..color = Brand.saffronGold.withValues(alpha: 0.25 * progress)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.25);
    canvas.drawCircle(c, r * 0.55, glow);

    final shown = (8 * progress).clamp(0, 8);
    for (var i = 0; i < shown.floor(); i++) {
      final a = -math.pi / 2 + i * math.pi / 4;
      final tip = c + Offset(math.cos(a), math.sin(a)) * r * 0.92;
      final left =
          c + Offset(math.cos(a - 0.42), math.sin(a - 0.42)) * r * 0.55;
      final right =
          c + Offset(math.cos(a + 0.42), math.sin(a + 0.42)) * r * 0.55;
      final p = Path()
        ..moveTo(c.dx + math.cos(a) * r * 0.25, c.dy + math.sin(a) * r * 0.25)
        ..quadraticBezierTo(left.dx, left.dy, tip.dx, tip.dy)
        ..quadraticBezierTo(
          right.dx,
          right.dy,
          c.dx + math.cos(a) * r * 0.25,
          c.dy + math.sin(a) * r * 0.25,
        );
      petals.color = (i.isEven ? Brand.saffronGold : Brand.lotusPink)
          .withValues(alpha: 0.9);
      canvas.drawPath(p, petals);
    }
    // Star.
    final s = r * 0.32 * Curves.easeOutBack.transform(progress.clamp(0, 1));
    final star = Path();
    for (var i = 0; i < 8; i++) {
      final a = -math.pi / 2 + i * math.pi / 4;
      final rr = i.isEven ? s : s * 0.36;
      final pt = c + Offset(math.cos(a), math.sin(a)) * rr;
      if (i == 0) {
        star.moveTo(pt.dx, pt.dy);
      } else {
        star.lineTo(pt.dx, pt.dy);
      }
    }
    star.close();
    canvas.drawPath(star, Paint()..color = const Color(0xFFFFF1CC));
  }

  @override
  bool shouldRepaint(LogoPainter old) => old.progress != progress;
}
