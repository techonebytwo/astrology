import 'dart:math' as math;

import 'package:jathagam/core/design/colors.dart';
import 'package:material_ui/material_ui.dart';

/// A section divider inspired by kolam: a row of dots joined by flowing
/// loops, with a lotus-like knot in the centre.
class KolamDivider extends StatelessWidget {
  const KolamDivider({super.key, this.height = 24});

  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: KolamPainter(AppColors.of(context).chartLine),
      ),
    ),
  );
}

class KolamPainter extends CustomPainter {
  KolamPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height / 2;
    final cx = size.width / 2;
    final line = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    final dot = Paint()..color = color.withValues(alpha: 0.8);
    final r = size.height * 0.28;
    const loops = 3;
    final span = size.width * 0.32;
    final step = span / loops;

    for (final dir in const [-1, 1]) {
      final fade = Path();
      for (var i = 0; i < loops; i++) {
        final x0 = cx + dir * (r * 1.6 + i * step);
        final x1 = x0 + dir * step;
        fade
          ..moveTo(x0, cy)
          ..cubicTo(
            x0 + dir * step * 0.3,
            cy - r,
            x1 - dir * step * 0.3,
            cy - r,
            x1,
            cy,
          )
          ..cubicTo(
            x1 - dir * step * 0.3,
            cy + r,
            x0 + dir * step * 0.3,
            cy + r,
            x0,
            cy,
          );
        canvas.drawCircle(Offset((x0 + x1) / 2, cy), 1.4, dot);
      }
      canvas.drawPath(fade, line);
      final tail = Offset(cx + dir * (r * 1.6 + span), cy);
      canvas.drawLine(
        tail,
        Offset(dir < 0 ? 0 : size.width, cy),
        line..color = color.withValues(alpha: 0.25),
      );
      line.color = color.withValues(alpha: 0.55);
    }
    // Central knot: four petals.
    for (var k = 0; k < 4; k++) {
      final a = k * math.pi / 2 + math.pi / 4;
      final p = Path()
        ..moveTo(cx, cy)
        ..quadraticBezierTo(
          cx + math.cos(a - 0.6) * r * 1.6,
          cy + math.sin(a - 0.6) * r * 1.6,
          cx + math.cos(a) * r * 1.4,
          cy + math.sin(a) * r * 1.4,
        )
        ..quadraticBezierTo(
          cx + math.cos(a + 0.6) * r * 1.6,
          cy + math.sin(a + 0.6) * r * 1.6,
          cx,
          cy,
        );
      canvas.drawPath(p, line);
    }
    canvas.drawCircle(Offset(cx, cy), 2, dot);
  }

  @override
  bool shouldRepaint(KolamPainter old) => old.color != color;
}
