import 'dart:math' as math;

import 'package:jathagam/core/astro/models/enums.dart';
import 'package:material_ui/material_ui.dart';

/// Original, code-drawn planet glyphs: each graha is a small orb with a
/// distinctive mark (rays, crescent, ring…).
class PlanetGlyph extends StatelessWidget {
  const PlanetGlyph(this.planet, {super.key, this.size = 28, this.color});

  final Planet planet;
  final double size;
  final Color? color;

  static Color tint(Planet p) => switch (p) {
    Planet.sun => const Color(0xFFF5A623),
    Planet.moon => const Color(0xFFDCE3F5),
    Planet.mars => const Color(0xFFE5533D),
    Planet.mercury => const Color(0xFF4CC38A),
    Planet.jupiter => const Color(0xFFF5C842),
    Planet.venus => const Color(0xFFF2F2F2),
    Planet.saturn => const Color(0xFF6F7BD9),
    Planet.rahu => const Color(0xFF9A8FB0),
    Planet.ketu => const Color(0xFFB39A7A),
  };

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _GlyphPainter(planet, color ?? tint(planet))),
    ),
  );
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter(this.planet, this.color);

  final Planet planet;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width * 0.28;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = color.withValues(alpha: 0.9);
    final glow = Paint()
      ..color = color.withValues(alpha: 0.18)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, size.width * 0.12);
    canvas.drawCircle(c, r * 1.3, glow);

    switch (planet) {
      case Planet.sun:
        canvas.drawCircle(c, r * 0.8, fill);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          canvas.drawLine(
            c + Offset(math.cos(a), math.sin(a)) * r * 1.15,
            c + Offset(math.cos(a), math.sin(a)) * r * 1.55,
            stroke,
          );
        }
      case Planet.moon:
        final p = Path()
          ..addOval(Rect.fromCircle(center: c, radius: r * 1.2))
          ..addOval(
            Rect.fromCircle(center: c + Offset(r * 0.55, -r * 0.2), radius: r),
          )
          ..fillType = PathFillType.evenOdd;
        canvas.drawPath(p, fill);
      case Planet.mars:
        canvas.drawCircle(c + Offset(-r * 0.2, r * 0.2), r * 0.85, stroke);
        final tip = c + Offset(r * 1.2, -r * 1.2);
        canvas
          ..drawLine(c + Offset(r * 0.45, -r * 0.45), tip, stroke)
          ..drawLine(tip, tip + Offset(-r * 0.6, 0), stroke)
          ..drawLine(tip, tip + Offset(0, r * 0.6), stroke);
      case Planet.mercury:
        canvas
          ..drawCircle(c, r * 0.75, stroke)
          ..drawArc(
            Rect.fromCircle(center: c + Offset(0, -r * 1.15), radius: r * 0.5),
            0,
            math.pi,
            false,
            stroke,
          )
          ..drawLine(c + Offset(0, r * 0.75), c + Offset(0, r * 1.5), stroke);
      case Planet.jupiter:
        canvas.drawCircle(c, r * 1.05, fill);
        final band = Paint()
          ..color = Colors.black.withValues(alpha: 0.25)
          ..strokeWidth = size.width * 0.05;
        canvas
          ..drawLine(c + Offset(-r, -r * 0.3), c + Offset(r, -r * 0.3), band)
          ..drawLine(
            c + Offset(-r * 0.9, r * 0.35),
            c + Offset(r * 0.9, r * 0.35),
            band,
          );
      case Planet.venus:
        canvas
          ..drawCircle(c + Offset(0, -r * 0.3), r * 0.75, stroke)
          ..drawLine(c + Offset(0, r * 0.45), c + Offset(0, r * 1.5), stroke)
          ..drawLine(
            c + Offset(-r * 0.45, r * 1.0),
            c + Offset(r * 0.45, r * 1.0),
            stroke,
          );
      case Planet.saturn:
        canvas
          ..drawCircle(c, r * 0.8, fill)
          ..save()
          ..translate(c.dx, c.dy)
          ..rotate(-0.35)
          ..drawOval(
            Rect.fromCenter(center: Offset.zero, width: r * 3, height: r * 0.9),
            stroke,
          )
          ..restore();
      case Planet.rahu:
      case Planet.ketu:
        final up = planet == Planet.rahu;
        final arc = Rect.fromCircle(
          center: c + Offset(0, up ? r * 0.3 : -r * 0.3),
          radius: r,
        );
        canvas.drawArc(arc, up ? math.pi : 0, math.pi, false, stroke);
        for (final dx in [-r, r]) {
          canvas.drawCircle(
            c +
                Offset(dx, up ? r * 0.3 : -r * 0.3) +
                Offset(0, up ? r * 0.35 : -r * 0.35),
            r * 0.28,
            fill,
          );
        }
    }
  }

  @override
  bool shouldRepaint(_GlyphPainter old) =>
      old.planet != planet || old.color != color;
}
