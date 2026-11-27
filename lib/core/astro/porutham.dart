import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';

/// Data-driven tables for the ten Tamil marriage poruthams.
///
/// Nakshatra indices: 0 Ashwini, 1 Bharani, 2 Karthigai, 3 Rohini,
/// 4 Mrigasirisham, 5 Thiruvathirai, 6 Punarpoosam, 7 Poosam, 8 Ayilyam,
/// 9 Magam, 10 Pooram, 11 Uthiram, 12 Hastham, 13 Chithirai, 14 Swathi,
/// 15 Visakam, 16 Anusham, 17 Kettai, 18 Moolam, 19 Pooradam, 20 Uthiradam,
/// 21 Thiruvonam, 22 Avittam, 23 Sathayam, 24 Poorattathi, 25 Uthirattathi,
/// 26 Revathi.
///
/// Rasi indices: 0 Mesham … 11 Meenam.
///
/// All counts go from the bride's star / rasi to the groom's, counting
/// inclusively (the bride's own star is 1).
abstract final class PoruthamTables {
  /// Gana of each nakshatra.
  static const List<Gana> gana = [
    Gana.deva, // Ashwini
    Gana.manushya, // Bharani
    Gana.rakshasa, // Karthigai
    Gana.manushya, // Rohini
    Gana.deva, // Mrigasirisham
    Gana.manushya, // Thiruvathirai
    Gana.deva, // Punarpoosam
    Gana.deva, // Poosam
    Gana.rakshasa, // Ayilyam
    Gana.rakshasa, // Magam
    Gana.manushya, // Pooram
    Gana.manushya, // Uthiram
    Gana.deva, // Hastham
    Gana.rakshasa, // Chithirai
    Gana.deva, // Swathi
    Gana.rakshasa, // Visakam
    Gana.deva, // Anusham
    Gana.rakshasa, // Kettai
    Gana.rakshasa, // Moolam
    Gana.manushya, // Pooradam
    Gana.manushya, // Uthiradam
    Gana.deva, // Thiruvonam
    Gana.rakshasa, // Avittam
    Gana.rakshasa, // Sathayam
    Gana.manushya, // Poorattathi
    Gana.manushya, // Uthirattathi
    Gana.deva, // Revathi
  ];

  /// Yoni animal of each nakshatra.
  static const List<Yoni> yoni = [
    Yoni.horse, // Ashwini
    Yoni.elephant, // Bharani
    Yoni.goat, // Karthigai
    Yoni.serpent, // Rohini
    Yoni.serpent, // Mrigasirisham
    Yoni.dog, // Thiruvathirai
    Yoni.cat, // Punarpoosam
    Yoni.goat, // Poosam
    Yoni.cat, // Ayilyam
    Yoni.rat, // Magam
    Yoni.rat, // Pooram
    Yoni.cow, // Uthiram
    Yoni.buffalo, // Hastham
    Yoni.tiger, // Chithirai
    Yoni.buffalo, // Swathi
    Yoni.tiger, // Visakam
    Yoni.deer, // Anusham
    Yoni.deer, // Kettai
    Yoni.dog, // Moolam
    Yoni.monkey, // Pooradam
    Yoni.mongoose, // Uthiradam
    Yoni.monkey, // Thiruvonam
    Yoni.lion, // Avittam
    Yoni.horse, // Sathayam
    Yoni.lion, // Poorattathi
    Yoni.cow, // Uthirattathi
    Yoni.elephant, // Revathi
  ];

  /// Enemy yoni pairs (mutual).
  static const List<(Yoni, Yoni)> yoniEnemies = [
    (Yoni.horse, Yoni.buffalo),
    (Yoni.elephant, Yoni.lion),
    (Yoni.goat, Yoni.monkey),
    (Yoni.serpent, Yoni.mongoose),
    (Yoni.dog, Yoni.deer),
    (Yoni.cat, Yoni.rat),
    (Yoni.cow, Yoni.tiger),
  ];

  /// Rajju group of each nakshatra.
  static const List<Rajju> rajju = [
    Rajju.paadha, // Ashwini
    Rajju.thodai, // Bharani
    Rajju.udhara, // Karthigai
    Rajju.kanta, // Rohini
    Rajju.siro, // Mrigasirisham
    Rajju.kanta, // Thiruvathirai
    Rajju.udhara, // Punarpoosam
    Rajju.thodai, // Poosam
    Rajju.paadha, // Ayilyam
    Rajju.paadha, // Magam
    Rajju.thodai, // Pooram
    Rajju.udhara, // Uthiram
    Rajju.kanta, // Hastham
    Rajju.siro, // Chithirai
    Rajju.kanta, // Swathi
    Rajju.udhara, // Visakam
    Rajju.thodai, // Anusham
    Rajju.paadha, // Kettai
    Rajju.paadha, // Moolam
    Rajju.thodai, // Pooradam
    Rajju.udhara, // Uthiradam
    Rajju.kanta, // Thiruvonam
    Rajju.siro, // Avittam
    Rajju.kanta, // Sathayam
    Rajju.udhara, // Poorattathi
    Rajju.thodai, // Uthirattathi
    Rajju.paadha, // Revathi
  ];

  /// Vedhai groups: any two different stars in the same group are mutually
  /// obstructing.
  static const List<Set<int>> vedhaiGroups = [
    {0, 17}, // Ashwini – Kettai
    {1, 16}, // Bharani – Anusham
    {2, 15}, // Karthigai – Visakam
    {3, 14}, // Rohini – Swathi
    {5, 21}, // Thiruvathirai – Thiruvonam
    {6, 20}, // Punarpoosam – Uthiradam
    {7, 19}, // Poosam – Pooradam
    {8, 18}, // Ayilyam – Moolam
    {9, 26}, // Magam – Revathi
    {10, 25}, // Pooram – Uthirattathi
    {11, 24}, // Uthiram – Poorattathi
    {12, 23}, // Hastham – Sathayam
    {4, 13, 22}, // Mrigasirisham – Chithirai – Avittam
  ];

  /// Vasiya rasis: for each rasi, the rasis that are "vasiyam" (attracted)
  /// to it.
  ///
  /// Source: the traditional Tamil Vasiya Porutham table as printed in the
  /// marriage-matching (thirumana porutham) section of standard Tamil
  /// almanacs (Vakya and Thirukanitha panchangams). The table is reproduced
  /// from that common tradition; regional almanacs differ in one or two
  /// entries, so it must be verified by the Tamil content reviewer.
  static const Map<int, Set<int>> vasiyam = {
    0: {4, 7}, // Mesham → Simmam, Viruchigam
    1: {3, 6}, // Rishabam → Kadagam, Thulam
    2: {5}, // Mithunam → Kanni
    3: {7, 8}, // Kadagam → Viruchigam, Dhanusu
    4: {6, 9}, // Simmam → Thulam, Magaram
    5: {1, 11}, // Kanni → Rishabam, Meenam
    6: {9, 5}, // Thulam → Magaram, Kanni
    7: {3, 5}, // Viruchigam → Kadagam, Kanni
    8: {11}, // Dhanusu → Meenam
    9: {0, 10}, // Magaram → Mesham, Kumbam
    10: {0}, // Kumbam → Mesham
    11: {9}, // Meenam → Magaram
  };

  /// Natural planetary friendships (only Sun … Saturn are rasi lords).
  static const Map<Planet, Set<Planet>> friends = {
    Planet.sun: {Planet.moon, Planet.mars, Planet.jupiter},
    Planet.moon: {Planet.sun, Planet.mercury},
    Planet.mars: {Planet.sun, Planet.moon, Planet.jupiter},
    Planet.mercury: {Planet.sun, Planet.venus},
    Planet.jupiter: {Planet.sun, Planet.moon, Planet.mars},
    Planet.venus: {Planet.mercury, Planet.saturn},
    Planet.saturn: {Planet.mercury, Planet.venus},
  };

  static const Map<Planet, Set<Planet>> enemies = {
    Planet.sun: {Planet.venus, Planet.saturn},
    Planet.moon: {},
    Planet.mars: {Planet.mercury},
    Planet.mercury: {Planet.moon},
    Planet.jupiter: {Planet.mercury, Planet.venus},
    Planet.venus: {Planet.sun, Planet.moon},
    Planet.saturn: {Planet.sun, Planet.moon, Planet.mars},
  };
}

enum Gana { deva, manushya, rakshasa }

enum Yoni {
  horse,
  elephant,
  goat,
  serpent,
  dog,
  cat,
  rat,
  cow,
  buffalo,
  tiger,
  deer,
  monkey,
  mongoose,
  lion,
}

enum Rajju { paadha, thodai, udhara, kanta, siro }

/// Planetary relationship from one planet's point of view.
enum Relation { friend, neutral, enemy }

Relation relation(Planet from, Planet to) {
  if (PoruthamTables.friends[from]?.contains(to) ?? false) {
    return Relation.friend;
  }
  if (PoruthamTables.enemies[from]?.contains(to) ?? false) {
    return Relation.enemy;
  }
  return Relation.neutral;
}

/// Inclusive count from star [from] to star [to] (1..27).
int starCount(int from, int to) => (to - from) % 27 + 1;

/// Inclusive count from rasi [from] to rasi [to] (1..12).
int rasiCount(int from, int to) => (to - from) % 12 + 1;

PoruthamItem _item(
  PoruthamKind kind,
  MatchStatus status,
  String reason, [
  Map<String, Object> params = const {},
]) => PoruthamItem(kind: kind, status: status, reason: reason, params: params);

PoruthamItem dinamPorutham(int bride, int groom) {
  final c = starCount(bride, groom);
  final good = const {0, 2, 4, 6, 8}.contains(c % 9);
  return _item(
    PoruthamKind.dinam,
    good ? MatchStatus.good : MatchStatus.bad,
    good ? 'goodCount' : 'badCount',
    {'count': c},
  );
}

PoruthamItem ganamPorutham(int bride, int groom) {
  final b = PoruthamTables.gana[bride];
  final g = PoruthamTables.gana[groom];
  final params = {'bride': b.name, 'groom': g.name};
  if (b == g) {
    return _item(PoruthamKind.ganam, MatchStatus.good, 'same', params);
  }
  final pair = {b, g};
  if (pair.containsAll(const {Gana.deva, Gana.manushya})) {
    return _item(
      PoruthamKind.ganam,
      MatchStatus.medium,
      'devaManushya',
      params,
    );
  }
  return _item(PoruthamKind.ganam, MatchStatus.bad, 'rakshasa', params);
}

PoruthamItem mahendramPorutham(int bride, int groom) {
  final c = starCount(bride, groom);
  final good = const {4, 7, 10, 13, 16, 19, 22, 25}.contains(c);
  return _item(
    PoruthamKind.mahendram,
    good ? MatchStatus.good : MatchStatus.bad,
    good ? 'goodCount' : 'badCount',
    {'count': c},
  );
}

PoruthamItem streeDeerghamPorutham(int bride, int groom) {
  final c = starCount(bride, groom);
  final status = c > 13
      ? MatchStatus.good
      : c >= 8
      ? MatchStatus.medium
      : MatchStatus.bad;
  return _item(PoruthamKind.streeDeergham, status, status.name, {'count': c});
}

PoruthamItem yoniPorutham(int bride, int groom) {
  final b = PoruthamTables.yoni[bride];
  final g = PoruthamTables.yoni[groom];
  final params = {'bride': b.name, 'groom': g.name};
  if (b == g) return _item(PoruthamKind.yoni, MatchStatus.good, 'same', params);
  final enemy = PoruthamTables.yoniEnemies.any(
    (e) => (e.$1 == b && e.$2 == g) || (e.$1 == g && e.$2 == b),
  );
  if (enemy) return _item(PoruthamKind.yoni, MatchStatus.bad, 'enemy', params);
  return _item(PoruthamKind.yoni, MatchStatus.medium, 'neutral', params);
}

PoruthamItem rasiPorutham(int brideRasi, int groomRasi) {
  final c = rasiCount(brideRasi, groomRasi);
  final params = <String, Object>{'count': c};
  if (c == 7) return _item(PoruthamKind.rasi, MatchStatus.good, 'best', params);
  if (c == 1) return _item(PoruthamKind.rasi, MatchStatus.good, 'same', params);
  final isTwoTwelve = c == 2 || c == 12;
  final isSixEight = c == 6 || c == 8;
  if (isTwoTwelve || isSixEight) {
    // Standard exception: when both rasis share a lord, or the lords are
    // mutual friends, the 2/12 and 6/8 placements are considered tolerable.
    final bl = rasiLords[brideRasi];
    final gl = rasiLords[groomRasi];
    final exception =
        bl == gl ||
        (relation(bl, gl) == Relation.friend &&
            relation(gl, bl) == Relation.friend);
    final kind = isTwoTwelve ? 'twoTwelve' : 'sixEight';
    return _item(
      PoruthamKind.rasi,
      exception ? MatchStatus.medium : MatchStatus.bad,
      exception ? '${kind}Exception' : kind,
      params,
    );
  }
  if (c > 6) return _item(PoruthamKind.rasi, MatchStatus.good, 'good', params);
  return _item(PoruthamKind.rasi, MatchStatus.medium, 'medium', params);
}

PoruthamItem rasiAthipathiPorutham(int brideRasi, int groomRasi) {
  final bl = rasiLords[brideRasi];
  final gl = rasiLords[groomRasi];
  final params = {'bride': bl.name, 'groom': gl.name};
  if (bl == gl) {
    return _item(
      PoruthamKind.rasiAthipathi,
      MatchStatus.good,
      'sameLord',
      params,
    );
  }
  final a = relation(bl, gl);
  final b = relation(gl, bl);
  if (a == Relation.enemy || b == Relation.enemy) {
    return _item(PoruthamKind.rasiAthipathi, MatchStatus.bad, 'enemy', params);
  }
  if (a == Relation.friend && b == Relation.friend) {
    return _item(
      PoruthamKind.rasiAthipathi,
      MatchStatus.good,
      'friend',
      params,
    );
  }
  return _item(
    PoruthamKind.rasiAthipathi,
    MatchStatus.medium,
    'neutral',
    params,
  );
}

PoruthamItem vasiyamPorutham(int brideRasi, int groomRasi) {
  final forward = PoruthamTables.vasiyam[brideRasi]!.contains(groomRasi);
  final backward = PoruthamTables.vasiyam[groomRasi]!.contains(brideRasi);
  if (forward && backward) {
    return _item(PoruthamKind.vasiyam, MatchStatus.good, 'mutual');
  }
  if (forward || backward) {
    return _item(PoruthamKind.vasiyam, MatchStatus.good, 'oneWay');
  }
  return _item(PoruthamKind.vasiyam, MatchStatus.bad, 'none');
}

PoruthamItem rajjuPorutham(int bride, int groom) {
  final b = PoruthamTables.rajju[bride];
  final g = PoruthamTables.rajju[groom];
  final params = {'bride': b.name, 'groom': g.name};
  if (b == g) return _item(PoruthamKind.rajju, MatchStatus.bad, 'same', params);
  return _item(PoruthamKind.rajju, MatchStatus.good, 'different', params);
}

PoruthamItem vedhaiPorutham(int bride, int groom) {
  final bad =
      bride != groom &&
      PoruthamTables.vedhaiGroups.any(
        (g) => g.contains(bride) && g.contains(groom),
      );
  return _item(
    PoruthamKind.vedhai,
    bad ? MatchStatus.bad : MatchStatus.good,
    bad ? 'vedhai' : 'none',
  );
}

/// Computes all ten poruthams.
PoruthamResult matchPorutham({
  required PoruthamPartner bride,
  required PoruthamPartner groom,
}) {
  final bn = bride.nakshatra;
  final gn = groom.nakshatra;
  return PoruthamResult(
    bride: bride,
    groom: groom,
    items: [
      dinamPorutham(bn, gn),
      ganamPorutham(bn, gn),
      mahendramPorutham(bn, gn),
      streeDeerghamPorutham(bn, gn),
      yoniPorutham(bn, gn),
      rasiPorutham(bride.rasi, groom.rasi),
      rasiAthipathiPorutham(bride.rasi, groom.rasi),
      vasiyamPorutham(bride.rasi, groom.rasi),
      rajjuPorutham(bn, gn),
      vedhaiPorutham(bn, gn),
    ],
  );
}
