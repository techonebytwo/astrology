import 'package:jathagam/core/data/app_settings.dart';
import 'package:material_ui/material_ui.dart';

/// A tappable region of the chart.
class ChartRegion {
  ChartRegion({required this.rasi, required this.path, required this.anchor});

  /// Rasi shown in this region (0 = Mesham).
  final int rasi;
  final Path path;

  /// Area where labels are laid out.
  final Rect anchor;
}

/// Geometry of the three supported chart styles.
abstract final class ChartLayouts {
  /// South Indian: signs fixed; Meenam top-left, clockwise.
  static const List<List<int?>> southGrid = [
    [11, 0, 1, 2],
    [10, null, null, 3],
    [9, null, null, 4],
    [8, 7, 6, 5],
  ];

  static List<ChartRegion> regions(
    ChartStyle style,
    Size size,
    int lagnaRasi,
  ) => switch (style) {
    ChartStyle.south => _south(size),
    ChartStyle.north => _north(size, lagnaRasi),
    ChartStyle.east => _east(size),
  };

  /// Area for the title in the middle of the chart.
  static Rect centre(ChartStyle style, Size size) {
    final w = size.width;
    return switch (style) {
      ChartStyle.south => Rect.fromLTWH(w / 4, w / 4, w / 2, w / 2),
      ChartStyle.east => Rect.fromLTWH(w / 3, w / 3, w / 3, w / 3),
      // North Indian has no free centre; the title is drawn outside.
      ChartStyle.north => Rect.zero,
    };
  }

  static List<ChartRegion> _south(Size size) {
    final cell = size.width / 4;
    return [
      for (var r = 0; r < 4; r++)
        for (var c = 0; c < 4; c++)
          if (southGrid[r][c] != null)
            ChartRegion(
              rasi: southGrid[r][c]!,
              path: Path()
                ..addRect(Rect.fromLTWH(c * cell, r * cell, cell, cell)),
              anchor: Rect.fromLTWH(c * cell, r * cell, cell, cell).deflate(4),
            ),
    ];
  }

  static Path _poly(List<Offset> pts) => Path()..addPolygon(pts, true);

  static Rect _anchor(List<Offset> pts, {double shrink = 0.6}) {
    final cx = pts.map((p) => p.dx).reduce((a, b) => a + b) / pts.length;
    final cy = pts.map((p) => p.dy).reduce((a, b) => a + b) / pts.length;
    final bounds = _poly(pts).getBounds();
    return Rect.fromCenter(
      center: Offset(cx, cy),
      width: bounds.width * shrink,
      height: bounds.height * shrink,
    );
  }

  /// North Indian diamond: houses fixed, Lagnam always in the top diamond,
  /// houses run counter-clockwise.
  static List<ChartRegion> _north(Size size, int lagnaRasi) {
    final w = size.width;
    const tl = Offset.zero;
    final tr = Offset(w, 0);
    final br = Offset(w, w);
    final bl = Offset(0, w);
    final mt = Offset(w / 2, 0);
    final mr = Offset(w, w / 2);
    final mb = Offset(w / 2, w);
    final ml = Offset(0, w / 2);
    final c = Offset(w / 2, w / 2);
    final p1 = Offset(w / 4, w / 4);
    final p2 = Offset(3 * w / 4, w / 4);
    final p3 = Offset(3 * w / 4, 3 * w / 4);
    final p4 = Offset(w / 4, 3 * w / 4);
    final houses = <List<Offset>>[
      [mt, p2, c, p1],
      [tl, mt, p1],
      [tl, p1, ml],
      [ml, p1, c, p4],
      [ml, p4, bl],
      [bl, p4, mb],
      [mb, p4, c, p3],
      [mb, p3, br],
      [br, p3, mr],
      [mr, p3, c, p2],
      [mr, p2, tr],
      [tr, p2, mt],
    ];
    return [
      for (var h = 0; h < 12; h++)
        ChartRegion(
          rasi: (lagnaRasi + h) % 12,
          path: _poly(houses[h]),
          anchor: _anchor(
            houses[h],
            shrink: houses[h].length == 4 ? 0.62 : 0.7,
          ),
        ),
    ];
  }

  /// East Indian: signs fixed, Mesham top-middle, counter-clockwise; corner
  /// cells are split diagonally.
  static List<ChartRegion> _east(Size size) {
    final w = size.width;
    final a = w / 3;
    final b = 2 * w / 3;
    Rect rect(double l, double t) => Rect.fromLTWH(l, t, a, a);
    ChartRegion r(int rasi, Rect rc) => ChartRegion(
      rasi: rasi,
      path: Path()..addRect(rc),
      anchor: rc.deflate(4),
    );
    ChartRegion t(int rasi, List<Offset> pts) => ChartRegion(
      rasi: rasi,
      path: _poly(pts),
      anchor: _anchor(pts, shrink: 0.75),
    );
    return [
      r(0, rect(a, 0)),
      t(1, [Offset.zero, Offset(a, 0), Offset(a, a)]),
      t(2, [Offset.zero, Offset(a, a), Offset(0, a)]),
      r(3, rect(0, a)),
      t(4, [Offset(0, b), Offset(a, b), Offset(0, w)]),
      t(5, [Offset(a, b), Offset(a, w), Offset(0, w)]),
      r(6, rect(a, b)),
      t(7, [Offset(b, b), Offset(b, w), Offset(w, w)]),
      t(8, [Offset(b, b), Offset(w, b), Offset(w, w)]),
      r(9, rect(b, a)),
      t(10, [Offset(w, 0), Offset(w, a), Offset(b, a)]),
      t(11, [Offset(b, 0), Offset(w, 0), Offset(b, a)]),
    ];
  }
}
