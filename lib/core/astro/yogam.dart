import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/yogam_result.dart';

/// Minimal facts about a chart that yogam rules need. Building rules on this
/// small value type (instead of the whole chart) keeps them trivially
/// unit-testable with hand-made placements.
class ChartFacts {
  ChartFacts({
    required this.lagnaRasi,
    required this.rasiOf,
    required this.longitudeOf,
  });

  /// Convenience constructor for tests: places each planet at the middle of
  /// the given rasi (15°).
  factory ChartFacts.fromRasis(int lagnaRasi, Map<Planet, int> rasis) {
    final all = {...rasis};
    if (all.containsKey(Planet.rahu) && !all.containsKey(Planet.ketu)) {
      all[Planet.ketu] = (all[Planet.rahu]! + 6) % 12;
    }
    return ChartFacts(
      lagnaRasi: lagnaRasi,
      rasiOf: all,
      longitudeOf: {for (final e in all.entries) e.key: e.value * 30 + 15.0},
    );
  }

  final int lagnaRasi;
  final Map<Planet, int> rasiOf;
  final Map<Planet, double> longitudeOf;

  int rasi(Planet p) => rasiOf[p]!;

  /// Whole-sign house of [p] from the Lagnam.
  int houseFromLagna(Planet p) => houseFrom(lagnaRasi, rasi(p));

  /// House of [p] counted from planet [ref].
  int houseFromPlanet(Planet ref, Planet p) => houseFrom(rasi(ref), rasi(p));

  /// Planets placed in [rasi].
  List<Planet> occupants(int rasi) => [
    for (final e in rasiOf.entries)
      if (e.value == rasi) e.key,
  ];

  Dignity dignity(Planet p) => dignityOf(p, rasi(p));

  /// Lord of the [house]-th house from the Lagnam.
  Planet lordOfHouse(int house) => rasiLords[(lagnaRasi + house - 1) % 12];

  /// Whether [p] is in a kendra (1, 4, 7, 10) from rasi [fromRasi].
  bool inKendraFrom(int fromRasi, Planet p) =>
      const {1, 4, 7, 10}.contains(houseFrom(fromRasi, rasi(p)));

  /// Whether [aspecting] casts a full (Parashari) aspect on rasi [target].
  bool aspects(Planet aspecting, int target) {
    final h = houseFrom(rasi(aspecting), target);
    final special = switch (aspecting) {
      Planet.mars => const {4, 7, 8},
      Planet.jupiter => const {5, 7, 9},
      Planet.saturn => const {3, 7, 10},
      _ => const {7},
    };
    return special.contains(h);
  }
}

/// A single data-driven yogam/dosham rule.
class YogamRule {
  const YogamRule(this.id, this.kind, this.evaluate);

  final String id;
  final YogamKind kind;

  /// Returns a result when the combination is present, otherwise null.
  final YogamResult? Function(ChartFacts facts) evaluate;
}

const List<Planet> _lunarPlanets = [
  Planet.mars,
  Planet.mercury,
  Planet.jupiter,
  Planet.venus,
  Planet.saturn,
];

YogamResult _yogam(String id, List<Planet> planets, {List<String>? reasons}) =>
    YogamResult(
      id: id,
      kind: YogamKind.yogam,
      planets: planets,
      reasons: reasons ?? const [],
    );

YogamRule _mahapurusha(String id, Planet planet) =>
    YogamRule(id, YogamKind.yogam, (f) {
      final d = f.dignity(planet);
      if ((d == Dignity.ownSign || d == Dignity.exalted) &&
          f.inKendraFrom(f.lagnaRasi, planet)) {
        return _yogam(
          id,
          [planet],
          reasons: [if (d == Dignity.exalted) 'exalted' else 'ownSign'],
        );
      }
      return null;
    });

/// All rules, evaluated in order.
final List<YogamRule> yogamRules = [
  // Jupiter in a kendra from the Moon.
  YogamRule('gajakesari', YogamKind.yogam, (f) {
    if (f.inKendraFrom(f.rasi(Planet.moon), Planet.jupiter)) {
      return _yogam('gajakesari', [Planet.jupiter, Planet.moon]);
    }
    return null;
  }),
  // Sun and Mercury in the same rasi.
  YogamRule('budhaditya', YogamKind.yogam, (f) {
    if (f.rasi(Planet.sun) == f.rasi(Planet.mercury)) {
      return _yogam('budhaditya', [Planet.sun, Planet.mercury]);
    }
    return null;
  }),
  // Moon and Mars conjoined, or in mutual 7th.
  YogamRule('chandraMangala', YogamKind.yogam, (f) {
    final h = f.houseFromPlanet(Planet.moon, Planet.mars);
    if (h == 1 || h == 7) {
      return _yogam(
        'chandraMangala',
        [Planet.moon, Planet.mars],
        reasons: [if (h == 1) 'conjunction' else 'mutualAspect'],
      );
    }
    return null;
  }),
  _mahapurusha('ruchaka', Planet.mars),
  _mahapurusha('bhadra', Planet.mercury),
  _mahapurusha('hamsa', Planet.jupiter),
  _mahapurusha('malavya', Planet.venus),
  _mahapurusha('sasa', Planet.saturn),
  // Neecha Bhanga: a debilitated planet whose debility is cancelled.
  YogamRule('neechaBhanga', YogamKind.yogam, (f) {
    final planets = <Planet>[];
    final reasons = <String>{};
    final moonRasi = f.rasi(Planet.moon);
    bool inKendra(Planet x) =>
        f.inKendraFrom(f.lagnaRasi, x) || f.inKendraFrom(moonRasi, x);
    for (final p in Planet.sevenPlanets) {
      if (f.dignity(p) != Dignity.debilitated) continue;
      final signLord = rasiLords[f.rasi(p)];
      final exaltLord = rasiLords[exaltationRasi[p]!];
      final exaltedHere = exaltationRasi.entries
          .where((e) => e.value == f.rasi(p))
          .map((e) => e.key);
      var cancelled = false;
      if (signLord != p && inKendra(signLord)) {
        reasons.add('debilitationLordInKendra');
        cancelled = true;
      }
      if (exaltLord != p && inKendra(exaltLord)) {
        reasons.add('exaltationLordInKendra');
        cancelled = true;
      }
      for (final x in exaltedHere) {
        if (x != p && inKendra(x)) {
          reasons.add('exaltedPlanetInKendra');
          cancelled = true;
        }
      }
      if (cancelled) planets.add(p);
    }
    if (planets.isEmpty) return null;
    return _yogam('neechaBhanga', planets, reasons: reasons.toList());
  }),
  // Kemadruma: no planet (except Sun / nodes) in 2nd or 12th from the Moon
  // nor with the Moon. Cancelled when a planet is in a kendra from Lagnam or
  // Moon.
  YogamRule('kemadruma', YogamKind.dosham, (f) {
    final moon = f.rasi(Planet.moon);
    final around = _lunarPlanets.where((p) {
      final h = f.houseFromPlanet(Planet.moon, p);
      return h == 2 || h == 12 || h == 1;
    });
    if (around.isNotEmpty) return null;
    final cancelPlanets = _lunarPlanets
        .where((p) => f.inKendraFrom(f.lagnaRasi, p) || f.inKendraFrom(moon, p))
        .toList();
    return YogamResult(
      id: 'kemadruma',
      kind: YogamKind.dosham,
      planets: const [Planet.moon],
      cancelled: cancelPlanets.isNotEmpty,
      reasons: cancelPlanets.isNotEmpty ? const ['planetInKendra'] : const [],
    );
  }),
  // Adhi: at least two natural benefics in 6/7/8 from the Moon.
  YogamRule('adhi', YogamKind.yogam, (f) {
    final hits = Planet.naturalBenefics.where((p) {
      final h = f.houseFromPlanet(Planet.moon, p);
      return h >= 6 && h <= 8;
    }).toList();
    if (hits.length >= 2) {
      return _yogam(
        'adhi',
        hits,
        reasons: [if (hits.length == 3) 'full' else 'partial'],
      );
    }
    return null;
  }),
  // Sunapha / Anapha / Durudhura: planets 2nd / 12th / both from the Moon.
  YogamRule('sunapha', YogamKind.yogam, (f) {
    final second = _inHouseFromMoon(f, 2);
    final twelfth = _inHouseFromMoon(f, 12);
    if (second.isNotEmpty && twelfth.isEmpty) return _yogam('sunapha', second);
    return null;
  }),
  YogamRule('anapha', YogamKind.yogam, (f) {
    final second = _inHouseFromMoon(f, 2);
    final twelfth = _inHouseFromMoon(f, 12);
    if (twelfth.isNotEmpty && second.isEmpty) return _yogam('anapha', twelfth);
    return null;
  }),
  YogamRule('durudhura', YogamKind.yogam, (f) {
    final second = _inHouseFromMoon(f, 2);
    final twelfth = _inHouseFromMoon(f, 12);
    if (second.isNotEmpty && twelfth.isNotEmpty) {
      return _yogam('durudhura', [...second, ...twelfth]);
    }
    return null;
  }),
  // Vipareetha Raja: lord of 6/8/12 placed in 6/8/12.
  YogamRule('vipareethaRaja', YogamKind.yogam, (f) {
    const dusthana = {6, 8, 12};
    final planets = <Planet>[];
    final reasons = <String>[];
    for (final (house, name) in const [
      (6, 'harsha'),
      (8, 'sarala'),
      (12, 'vimala'),
    ]) {
      final lord = f.lordOfHouse(house);
      if (dusthana.contains(f.houseFromLagna(lord))) {
        if (!planets.contains(lord)) planets.add(lord);
        reasons.add(name);
      }
    }
    if (planets.isEmpty) return null;
    return _yogam('vipareethaRaja', planets, reasons: reasons);
  }),
  const YogamRule('sevvaiDosham', YogamKind.dosham, evaluateSevvaiDosham),
  const YogamRule('kalaSarpa', YogamKind.dosham, evaluateKalaSarpa),
];

List<Planet> _inHouseFromMoon(ChartFacts f, int house) => _lunarPlanets
    .where((p) => f.houseFromPlanet(Planet.moon, p) == house)
    .toList();

/// Runs every rule over [facts].
List<YogamResult> evaluateYogams(ChartFacts facts) => [
  for (final rule in yogamRules) ?rule.evaluate(facts),
];

/// Sevvai (Chevvai / Kuja) Dosham: Mars in 2, 4, 7, 8 or 12 from the Lagnam,
/// the Moon or Venus.
///
/// Standard exceptions applied (as commonly printed in Tamil panchangams):
/// * Mars in its own sign (Mesham, Viruchigam) or exalted (Magaram).
/// * Mars conjoined with or aspected by Jupiter, or conjoined with the Moon.
/// * Lagnam is Kadagam or Simmam (Mars is yoga-karaka).
/// * House-specific signs: 2nd in Mithunam/Kanni, 4th in Mesham/Viruchigam,
///   7th in Kadagam/Magaram, 8th in Dhanusu/Meenam, 12th in Rishabam/Thulam.
YogamResult? evaluateSevvaiDosham(ChartFacts f) {
  const doshaHouses = {2, 4, 7, 8, 12};
  final reasons = <String>[];
  final marsRasi = f.rasi(Planet.mars);
  final fromLagna = f.houseFromLagna(Planet.mars);
  if (doshaHouses.contains(fromLagna)) reasons.add('fromLagna');
  if (doshaHouses.contains(f.houseFromPlanet(Planet.moon, Planet.mars))) {
    reasons.add('fromMoon');
  }
  if (doshaHouses.contains(f.houseFromPlanet(Planet.venus, Planet.mars))) {
    reasons.add('fromVenus');
  }
  if (reasons.isEmpty) return null;

  final exceptions = <String>[];
  final dignity = f.dignity(Planet.mars);
  if (dignity == Dignity.ownSign || dignity == Dignity.exalted) {
    exceptions.add('marsStrong');
  }
  if (f.rasi(Planet.jupiter) == marsRasi ||
      f.aspects(Planet.jupiter, marsRasi)) {
    exceptions.add('jupiterAspect');
  }
  if (f.rasi(Planet.moon) == marsRasi) exceptions.add('moonConjunct');
  if (f.lagnaRasi == 3 || f.lagnaRasi == 4) {
    exceptions.add('lagnaKadagamSimmam');
  }
  const houseSigns = {
    2: {2, 5},
    4: {0, 7},
    7: {3, 9},
    8: {8, 11},
    12: {1, 6},
  };
  if (houseSigns[fromLagna]?.contains(marsRasi) ?? false) {
    exceptions.add('houseSignException');
  }
  return YogamResult(
    id: 'sevvaiDosham',
    kind: YogamKind.dosham,
    planets: const [Planet.mars],
    cancelled: exceptions.isNotEmpty,
    reasons: [...reasons, ...exceptions],
  );
}

/// Kala Sarpa Dosham: all seven planets lie on one side of the Rahu–Ketu
/// axis. `rahuToKetu` (classic Kala Sarpa) when they fall in the arc from
/// Rahu forward to Ketu, `ketuToRahu` (often called Kala Amirtha) otherwise.
YogamResult? evaluateKalaSarpa(ChartFacts f) {
  final rahu = f.longitudeOf[Planet.rahu]!;
  var forward = 0;
  var backward = 0;
  for (final p in Planet.sevenPlanets) {
    final d = norm360(f.longitudeOf[p]! - rahu);
    if (d > 0 && d < 180) {
      forward++;
    } else if (d > 180 && d < 360) {
      backward++;
    }
  }
  if (forward == 7) {
    return const YogamResult(
      id: 'kalaSarpa',
      kind: YogamKind.dosham,
      planets: [Planet.rahu, Planet.ketu],
      reasons: ['rahuToKetu'],
    );
  }
  if (backward == 7) {
    return const YogamResult(
      id: 'kalaSarpa',
      kind: YogamKind.dosham,
      planets: [Planet.ketu, Planet.rahu],
      reasons: ['ketuToRahu'],
    );
  }
  return null;
}
