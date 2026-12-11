import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/panchangam.dart';

/// One of the 249 KP sub divisions of the zodiac.
class KpSub {
  const KpSub({
    required this.number,
    required this.start,
    required this.end,
    required this.signLord,
    required this.starLord,
    required this.subLord,
  });

  /// 1..249 (the horary number).
  final int number;

  /// Sidereal start / end longitude.
  final double start;
  final double end;
  final Planet signLord;
  final Planet starLord;
  final Planet subLord;
}

/// Sign / star / sub / sub-sub lords of a longitude.
class KpLords {
  const KpLords(this.signLord, this.starLord, this.subLord, this.subSubLord);

  final Planet signLord;
  final Planet starLord;
  final Planet subLord;
  final Planet subSubLord;
}

/// Splits [lengthDeg] that starts with [firstLord] into nine Vimshottari
/// proportional parts: (start offset, length, lord).
List<(double, double, Planet)> _vimshottariParts(
  double lengthDeg,
  Planet firstLord,
) {
  final startIdx = vimshottariOrder.indexOf(firstLord);
  var offset = 0.0;
  final parts = <(double, double, Planet)>[];
  for (var i = 0; i < 9; i++) {
    final lord = vimshottariOrder[(startIdx + i) % 9];
    final len = lengthDeg * vimshottariYears[lord]! / 120;
    parts.add((offset, len, lord));
    offset += len;
  }
  return parts;
}

List<KpSub>? _table;

/// The KP sub table: each nakshatra is divided into nine subs in Vimshottari
/// proportion (starting with the nakshatra lord); subs that cross a sign
/// boundary are split, which yields exactly 249 divisions.
List<KpSub> kpSubTable() {
  if (_table != null) return _table!;
  final out = <KpSub>[];
  for (var n = 0; n < 27; n++) {
    final nStart = n * nakshatraArc;
    final starLord = nakshatraLord(n);
    for (final (offset, len, subLord) in _vimshottariParts(
      nakshatraArc,
      starLord,
    )) {
      var a = nStart + offset;
      final b = nStart + offset + len;
      // Split at a sign boundary (multiples of 30°).
      final boundary = ((a / 30).floor() + 1) * 30.0;
      final pieces = <(double, double)>[];
      if (boundary < b - 1e-9 && boundary > a + 1e-9) {
        pieces
          ..add((a, boundary))
          ..add((boundary, b));
      } else {
        pieces.add((a, b));
      }
      for (final (s, e) in pieces) {
        out.add(
          KpSub(
            number: out.length + 1,
            start: s,
            end: e,
            signLord: rasiLords[(s / 30).floor() % 12],
            starLord: starLord,
            subLord: subLord,
          ),
        );
      }
      a = b;
    }
  }
  return _table = out;
}

/// KP lords of a sidereal longitude.
KpLords kpLordsOf(double lon) {
  final l = norm360(lon);
  final n = nakshatraOf(l);
  final starLord = nakshatraLord(n);
  final inStar = l - n * nakshatraArc;
  var subLord = starLord;
  var subStart = 0.0;
  var subLen = nakshatraArc;
  for (final (offset, len, lord) in _vimshottariParts(nakshatraArc, starLord)) {
    if (inStar >= offset - 1e-12 && inStar < offset + len) {
      subLord = lord;
      subStart = offset;
      subLen = len;
      break;
    }
  }
  var subSub = subLord;
  for (final (offset, len, lord) in _vimshottariParts(subLen, subLord)) {
    if (inStar - subStart >= offset - 1e-12 &&
        inStar - subStart < offset + len) {
      subSub = lord;
      break;
    }
  }
  return KpLords(rasiLords[rasiOf(l)], starLord, subLord, subSub);
}

/// KP question categories with the houses that favour / deny the matter.
/// Conventions follow common KP practice (K. S. Krishnamurti's Readers);
/// they are shown as indicative guidance and need expert review.
enum KpQuestion {
  marriage(7, {2, 7, 11}, {1, 6, 10}),
  job(10, {2, 6, 10, 11}, {1, 5, 9}),
  health(1, {1, 5, 11}, {6, 8, 12}),
  property(4, {4, 11, 12}, {3, 5, 10}),
  childbirth(5, {2, 5, 11}, {1, 4, 10}),
  foreignTravel(12, {3, 9, 12}, {2, 4, 11}),
  litigation(6, {6, 11}, {5, 8, 12}),
  education(4, {4, 9, 11}, {3, 8, 10});

  KpQuestion(this.mainCusp, this.favourable, this.adverse);

  final int mainCusp;
  final Set<int> favourable;
  final Set<int> adverse;
}

class KpPlanet {
  const KpPlanet({
    required this.planet,
    required this.longitude,
    required this.retrograde,
    required this.lords,
    required this.house,
  });

  final Planet planet;
  final double longitude;
  final bool retrograde;
  final KpLords lords;

  /// Placidus house (1..12) the planet occupies.
  final int house;
}

class KpCusp {
  const KpCusp(this.house, this.longitude, this.lords);

  final int house;
  final double longitude;
  final KpLords lords;
}

/// Result of the main-cusp sub-lord test.
class KpVerdict {
  const KpVerdict({
    required this.question,
    required this.cuspSubLord,
    required this.starLordOfSubLord,
    required this.signified,
    required this.favourableHits,
    required this.adverseHits,
  });

  final KpQuestion question;
  final Planet cuspSubLord;
  final Planet starLordOfSubLord;

  /// Houses signified by the sub lord through its star lord (and itself).
  final Set<int> signified;
  final Set<int> favourableHits;
  final Set<int> adverseHits;

  /// Indicative: favourable houses signified and not outnumbered.
  bool get favourable =>
      favourableHits.isNotEmpty && favourableHits.length >= adverseHits.length;
}

class KpChart {
  const KpChart({
    required this.number,
    required this.queryUtc,
    required this.cusps,
    required this.planets,
    required this.significators,
    required this.rulingPlanets,
    required this.ayanamsaValue,
  });

  final int number;
  final DateTime queryUtc;
  final List<KpCusp> cusps;
  final List<KpPlanet> planets;

  /// House (1..12) → four levels: A: planets in the star of occupants,
  /// B: occupants, C: planets in the star of the owner, D: the owner.
  final Map<int, List<List<Planet>>> significators;

  /// Day lord, Moon star / sign lord, Lagna star / sign lord (at the moment).
  final Map<String, Planet> rulingPlanets;
  final double ayanamsaValue;

  KpPlanet planet(Planet p) => planets.firstWhere((e) => e.planet == p);

  /// Houses a planet signifies (any of the four levels).
  Set<int> housesSignifiedBy(Planet p) => {
    for (final e in significators.entries)
      if (e.value.any((level) => level.contains(p))) e.key,
  };

  KpVerdict verdict(KpQuestion q) {
    final csl = cusps[q.mainCusp - 1].lords.subLord;
    final starLord = planet(csl).lords.starLord;
    final signified = {
      ...housesSignifiedBy(starLord),
      ...housesSignifiedBy(csl),
    };
    return KpVerdict(
      question: q,
      cuspSubLord: csl,
      starLordOfSubLord: starLord,
      signified: signified,
      favourableHits: signified.intersection(q.favourable),
      adverseHits: signified.intersection(q.adverse),
    );
  }
}

/// KP horary (prasannam) from a number 1–249.
///
/// The number fixes the Lagnam at the start of that sub; the other cusps are
/// Placidus cusps for the moment at which the ascendant reaches that point
/// at the query place. Planets are taken at the actual query time. Always
/// uses the KP (Krishnamurti) ayanamsa.
class KpCalculator {
  const KpCalculator(this.eph);

  final Ephemeris eph;
  static const Ayanamsa _ayanamsa = Ayanamsa.kp;

  KpChart horary({
    required int number,
    required DateTime queryUtc,
    required double latitude,
    required double longitude,
    required int localWeekday,
  }) {
    if (number < 1 || number > 249) {
      throw RangeError.range(number, 1, 249, 'number');
    }
    // A hair inside the sub so the Lagnam's lords are those of the sub
    // itself, not of the previous one, despite floating-point rounding.
    final target = kpSubTable()[number - 1].start + 1e-7;
    final jdQuery = eph.julianDayUt(queryUtc);
    final jdCusp = _timeOfAscendant(target, jdQuery, latitude, longitude);
    final rawCusps = eph.placidusCusps(jdCusp, latitude, longitude, _ayanamsa);
    rawCusps[0] = target;
    final cusps = [
      for (var i = 0; i < 12; i++)
        KpCusp(i + 1, rawCusps[i], kpLordsOf(rawCusps[i])),
    ];

    int houseOf(double lon) {
      for (var i = 0; i < 12; i++) {
        final a = rawCusps[i];
        final b = rawCusps[(i + 1) % 12];
        if (norm360(lon - a) < norm360(b - a)) return i + 1;
      }
      return 12;
    }

    final planets = [
      for (final p in Planet.values)
        () {
          final pos = eph.siderealPosition(
            jdQuery,
            p,
            _ayanamsa,
            NodeType.mean,
          );
          return KpPlanet(
            planet: p,
            longitude: pos.longitude,
            retrograde: pos.speed < 0 && !p.isNode,
            lords: kpLordsOf(pos.longitude),
            house: houseOf(pos.longitude),
          );
        }(),
    ];

    final significators = <int, List<List<Planet>>>{};
    for (var h = 1; h <= 12; h++) {
      final occupants = [
        for (final p in planets)
          if (p.house == h) p.planet,
      ];
      final owner = cusps[h - 1].lords.signLord;
      final inStarOfOccupants = [
        for (final p in planets)
          if (occupants.contains(p.lords.starLord)) p.planet,
      ];
      final inStarOfOwner = [
        for (final p in planets)
          if (p.lords.starLord == owner) p.planet,
      ];
      significators[h] = [
        inStarOfOccupants,
        occupants,
        inStarOfOwner,
        [owner],
      ];
    }

    final moon = planets.firstWhere((p) => p.planet == Planet.moon);
    final actualAsc = eph.siderealAscendant(
      jdQuery,
      latitude,
      longitude,
      _ayanamsa,
    );
    final ascLords = kpLordsOf(actualAsc);
    return KpChart(
      number: number,
      queryUtc: queryUtc,
      cusps: cusps,
      planets: planets,
      significators: significators,
      rulingPlanets: {
        'dayLord': weekdayLordOf(localWeekday),
        'moonStarLord': moon.lords.starLord,
        'moonSignLord': moon.lords.signLord,
        'lagnaStarLord': ascLords.starLord,
        'lagnaSignLord': ascLords.signLord,
      },
      ayanamsaValue: eph.ayanamsa(jdQuery, _ayanamsa),
    );
  }

  /// Finds a JD within one sidereal day after [jd0] at which the sidereal
  /// ascendant equals [target].
  double _timeOfAscendant(double target, double jd0, double lat, double lon) {
    double diff(double jd) {
      final d = norm360(
        eph.siderealAscendant(jd, lat, lon, _ayanamsa) - target,
      );
      return d > 180 ? d - 360 : d;
    }

    const step = 4 / 1440; // 4 minutes
    var a = jd0;
    var da = diff(a);
    for (var i = 0; i < 400; i++) {
      final b = a + step;
      final db = diff(b);
      if (da <= 0 && db > 0 && db - da < 90) {
        var lo = a;
        var hi = b;
        for (var k = 0; k < 40; k++) {
          final mid = (lo + hi) / 2;
          if (diff(mid) <= 0) {
            lo = mid;
          } else {
            hi = mid;
          }
        }
        return (lo + hi) / 2;
      }
      a = b;
      da = db;
    }
    return jd0;
  }
}
