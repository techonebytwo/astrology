import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';

/// One label inside a chart cell (a planet or the Lagnam).
class ChartBody {
  const ChartBody({required this.planet, required this.retrograde});

  /// Null for the Lagnam marker.
  final Planet? planet;
  final bool retrograde;

  bool get isLagna => planet == null;
}

/// Everything a chart painter needs: which bodies sit in which rasi.
class ChartData {
  const ChartData({required this.lagnaRasi, required this.bodies});

  /// Raasi (D1) placements.
  factory ChartData.raasi(JathagamChart c) => ChartData(
    lagnaRasi: c.lagna.rasi,
    bodies: _group(c.lagna.rasi, [
      for (final p in c.planets) (p.rasi, p.planet, p.retrograde),
    ]),
  );

  /// Navamsam (D9) placements.
  factory ChartData.navamsa(JathagamChart c) => ChartData(
    lagnaRasi: c.lagna.navamsaRasi,
    bodies: _group(c.lagna.navamsaRasi, [
      for (final p in c.planets) (p.navamsaRasi, p.planet, p.retrograde),
    ]),
  );

  final int lagnaRasi;

  /// rasi (0..11) → bodies, Lagnam first.
  final Map<int, List<ChartBody>> bodies;

  List<ChartBody> at(int rasi) => bodies[rasi] ?? const [];

  static Map<int, List<ChartBody>> _group(
    int lagna,
    List<(int, Planet, bool)> placements,
  ) {
    final map = <int, List<ChartBody>>{
      lagna: [const ChartBody(planet: null, retrograde: false)],
    };
    for (final (rasi, planet, retro) in placements) {
      // Rahu/Ketu are always retrograde; the mark is only shown for others.
      map
          .putIfAbsent(rasi, () => [])
          .add(ChartBody(planet: planet, retrograde: retro && !planet.isNode));
    }
    return map;
  }

  /// Order in which bodies animate in (Lagnam, then Sun … Ketu).
  int orderOf(ChartBody b) => b.planet == null ? 0 : b.planet!.index + 1;

  static const int animatedCount = 10;
}
