import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_layouts.dart';
import 'package:material_ui/material_ui.dart';

/// Text and colours a chart needs (resolved from theme + localisation).
class ChartStyleSpec {
  const ChartStyleSpec({
    required this.line,
    required this.glow,
    required this.text,
    required this.muted,
    required this.accent,
    required this.textStyle,
    required this.planetAbbr,
    required this.lagnaAbbr,
    required this.retroMark,
    required this.rasiNames,
    required this.cellLabel,
    required this.emptyCellLabel,
  });

  final Color line;
  final Color glow;
  final Color text;
  final Color muted;
  final Color accent;
  final TextStyle textStyle;
  final List<String> planetAbbr;
  final String lagnaAbbr;
  final String retroMark;
  final List<String> rasiNames;
  final String Function(String sign, String planets) cellLabel;
  final String Function(String sign) emptyCellLabel;

  String bodyLabel(ChartBody b) {
    if (b.isLagna) return lagnaAbbr;
    final abbr = planetAbbr[b.planet!.index];
    return b.retrograde ? '$abbr$retroMark' : abbr;
  }
}

/// Paints South / North / East Indian charts as crisp vector grids.
class JathagamChartPainter extends CustomPainter {
  JathagamChartPainter({
    required this.style,
    required this.data,
    required this.spec,
    required this.titleLines,
    required this.progress,
    this.selectedRasi,
  }) : super(repaint: progress);

  final ChartStyle style;
  final ChartData data;
  final ChartStyleSpec spec;
  final List<String> titleLines;

  /// 0..1, drives the one-by-one reveal of planets.
  final Animation<double> progress;
  final int? selectedRasi;

  @override
  void paint(Canvas canvas, Size size) {
    final regions = ChartLayouts.regions(style, size, data.lagnaRasi);
    final line = Paint()
      ..color = spec.line.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..isAntiAlias = true;

    // Lagnam glow first so lines stay crisp on top.
    for (final r in regions) {
      if (r.rasi == data.lagnaRasi) {
        final bounds = r.path.getBounds();
        canvas
          ..save()
          ..clipPath(r.path)
          ..drawRect(
            bounds,
            Paint()
              ..shader = RadialGradient(
                colors: [spec.glow, spec.glow.withValues(alpha: 0)],
              ).createShader(bounds.inflate(bounds.width * 0.3)),
          )
          ..restore();
      }
      if (r.rasi == selectedRasi) {
        canvas.drawPath(
          r.path,
          Paint()..color = spec.accent.withValues(alpha: 0.12),
        );
      }
    }

    // Outer frame with soft glow.
    final outer = Offset.zero & size;
    canvas.drawRect(
      outer.deflate(0.6),
      Paint()
        ..color = spec.glow
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    for (final r in regions) {
      canvas.drawPath(r.path, line);
    }
    if (style == ChartStyle.south) _southLagnaMark(canvas, size, line);

    final t = progress.value;
    for (final r in regions) {
      _paintBodies(canvas, r, t);
      if (style == ChartStyle.north) _paintSignNumber(canvas, r);
    }
    _paintTitle(canvas, size);
  }

  /// Traditional diagonal stroke in the Lagnam cell's corner.
  void _southLagnaMark(Canvas canvas, Size size, Paint line) {
    final cell = size.width / 4;
    for (var row = 0; row < 4; row++) {
      for (var col = 0; col < 4; col++) {
        if (ChartLayouts.southGrid[row][col] == data.lagnaRasi) {
          final o = Offset(col * cell, row * cell);
          canvas.drawLine(
            o + Offset(cell * 0.32, 0),
            o + Offset(0, cell * 0.32),
            line
              ..strokeWidth = 1.6
              ..color = spec.accent,
          );
          line
            ..strokeWidth = 1.2
            ..color = spec.line.withValues(alpha: 0.85);
        }
      }
    }
  }

  void _paintBodies(Canvas canvas, ChartRegion r, double t) {
    final bodies = data.at(r.rasi);
    if (bodies.isEmpty) return;
    final base = spec.textStyle;
    final fontSize = _fitFontSize(r.anchor, bodies.length);
    final spans = <InlineSpan>[];
    for (var i = 0; i < bodies.length; i++) {
      final b = bodies[i];
      final order = data.orderOf(b);
      final start = order / ChartData.animatedCount;
      final local = ((t - start) * ChartData.animatedCount).clamp(0.0, 1.0);
      final color = b.isLagna ? spec.accent : spec.text;
      if (i > 0) spans.add(const TextSpan(text: ' '));
      spans.add(
        TextSpan(
          text: spec.bodyLabel(b),
          style: base.copyWith(
            fontSize: fontSize,
            color: color.withValues(alpha: color.a * local),
            fontWeight: b.isLagna ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      );
    }
    final tp = TextPainter(
      text: TextSpan(children: spans),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: math.max(1, r.anchor.width));
    final dy = (r.anchor.height - tp.height) / 2;
    tp.paint(
      canvas,
      Offset(
        r.anchor.left + (r.anchor.width - tp.width) / 2,
        r.anchor.top + math.max(0, dy),
      ),
    );
    tp.dispose();
  }

  double _fitFontSize(Rect anchor, int count) {
    final base = anchor.shortestSide / 3.2;
    final shrink = count > 4 ? 0.78 : (count > 2 ? 0.9 : 1.0);
    return (base * shrink).clamp(8.0, 18.0);
  }

  void _paintSignNumber(Canvas canvas, ChartRegion r) {
    final tp = TextPainter(
      text: TextSpan(
        text: '${r.rasi + 1}',
        style: spec.textStyle.copyWith(
          fontSize: (r.anchor.shortestSide / 5).clamp(8.0, 12.0),
          color: spec.muted,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final c = r.path.getBounds().center;
    final anchor = Offset(c.dx - tp.width / 2, r.anchor.bottom - tp.height);
    tp
      ..paint(canvas, anchor)
      ..dispose();
  }

  void _paintTitle(Canvas canvas, Size size) {
    final rect = ChartLayouts.centre(style, size);
    if (rect.isEmpty || titleLines.isEmpty) return;
    final spans = <InlineSpan>[];
    for (var i = 0; i < titleLines.length; i++) {
      spans.add(
        TextSpan(
          text: '${titleLines[i]}${i < titleLines.length - 1 ? '\n' : ''}',
          style: spec.textStyle.copyWith(
            fontSize: i == 0 ? rect.width / 9 : rect.width / 13,
            color: i == 0 ? spec.accent : spec.muted,
            fontWeight: i == 0 ? FontWeight.w700 : FontWeight.w500,
            height: 1.3,
          ),
        ),
      );
    }
    final tp = TextPainter(
      text: TextSpan(children: spans),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      maxLines: 5,
      ellipsis: '…',
    )..layout(maxWidth: rect.width - 12);
    tp
      ..paint(
        canvas,
        Offset(rect.center.dx - tp.width / 2, rect.center.dy - tp.height / 2),
      )
      ..dispose();
  }

  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) {
    final regions = ChartLayouts.regions(style, size, data.lagnaRasi);
    return [
      for (final r in regions)
        CustomPainterSemantics(
          rect: r.path.getBounds(),
          properties: SemanticsProperties(
            label: _semanticLabel(r.rasi),
            textDirection: TextDirection.ltr,
            button: true,
          ),
        ),
    ];
  };

  String _semanticLabel(int rasi) {
    final sign = spec.rasiNames[rasi];
    final bodies = data.at(rasi);
    if (bodies.isEmpty) return spec.emptyCellLabel(sign);
    return spec.cellLabel(sign, bodies.map(spec.bodyLabel).join(', '));
  }

  @override
  bool shouldRepaint(JathagamChartPainter oldDelegate) =>
      oldDelegate.style != style ||
      oldDelegate.data != data ||
      oldDelegate.spec != spec ||
      oldDelegate.selectedRasi != selectedRasi ||
      oldDelegate.titleLines.join() != titleLines.join();

  @override
  bool shouldRebuildSemantics(JathagamChartPainter oldDelegate) =>
      oldDelegate.data != data ||
      oldDelegate.style != style ||
      oldDelegate.spec != spec;
}
