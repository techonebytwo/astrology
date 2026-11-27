import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/dasa.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/lagna.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/navamsa.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/astro/yogam.dart';

/// Assembles a full [JathagamChart] from birth data.
class ChartCalculator {
  const ChartCalculator(this.eph);

  final Ephemeris eph;

  JathagamChart compute(BirthData birth, AstroSettings settings) {
    final resolved = resolveBirthTime(birth);
    return computeAt(birth, settings, resolved.utc, resolved.offset);
  }

  JathagamChart computeAt(
    BirthData birth,
    AstroSettings settings,
    DateTime utc,
    Duration offset,
  ) {
    final jd = eph.julianDayUt(utc);
    final a = settings.ayanamsa;
    final lagna = computeLagna(eph, jd, birth.latitude, birth.longitude, a);

    final raw = {
      for (final p in Planet.values)
        p: eph.siderealPosition(jd, p, a, settings.nodeType),
    };
    final sunLon = raw[Planet.sun]!.longitude;

    final planets = [
      for (final p in Planet.values) _position(p, raw[p]!, sunLon, lagna.rasi),
    ];

    final madhya = eph.sripatiMadhya(jd, birth.latitude, birth.longitude, a);
    final bhavas = [
      for (var i = 0; i < 12; i++)
        Bhava(
          number: i + 1,
          rasi: (lagna.rasi + i) % 12,
          lord: rasiLords[(lagna.rasi + i) % 12],
          occupants: [
            for (final p in planets)
              if (p.house == i + 1) p.planet,
          ],
          madhya: madhya[i],
          sandhi: _midpoint(madhya[(i + 11) % 12], madhya[i]),
        ),
    ];

    final moonLon = raw[Planet.moon]!.longitude;
    final dasa = VimshottariDasa(settings.dasaYearLength);
    final facts = ChartFacts(
      lagnaRasi: lagna.rasi,
      rasiOf: {for (final p in planets) p.planet: p.rasi},
      longitudeOf: {for (final p in planets) p.planet: p.longitude},
    );

    return JathagamChart(
      birth: birth,
      settings: settings,
      utc: utc,
      utcOffset: offset,
      julianDayUt: jd,
      ayanamsaValue: eph.ayanamsa(jd, a),
      lagna: lagna,
      planets: planets,
      bhavas: bhavas,
      dasaBalance: dasa.balance(moonLon),
      dasas: dasa.timeline(moonLon, utc),
      yogams: evaluateYogams(facts),
    );
  }

  /// Midpoint going forward from [a] to [b] (Sripati sandhi).
  static double _midpoint(double a, double b) =>
      norm360(a + norm360(b - a) / 2);

  PlanetPosition _position(
    Planet p,
    BodyPosition pos,
    double sunLon,
    int lagnaRasi,
  ) {
    final lon = pos.longitude;
    final rasi = rasiOf(lon);
    // Nodes are normally retrograde; the speed sign decides for every graha.
    final retro = pos.speed < 0;
    final orb = combustionOrb(p, retrograde: retro);
    return PlanetPosition(
      planet: p,
      longitude: lon,
      speed: pos.speed,
      rasi: rasi,
      degreeInRasi: degreeInRasi(lon),
      nakshatra: nakshatraOf(lon),
      padam: padamOf(lon),
      nakshatraLord: nakshatraLordOf(lon),
      retrograde: retro,
      combust: orb != null && angularDistance(lon, sunLon) < orb,
      dignity: dignityOf(p, rasi),
      navamsaRasi: navamsaRasiOf(lon),
      house: houseFrom(lagnaRasi, rasi),
    );
  }
}
