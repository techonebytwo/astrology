import 'package:jathagam/core/astro/models/enums.dart';

/// Arc of one nakshatra: 13°20′.
const double nakshatraArc = 360 / 27;

/// Arc of one padam (quarter of a nakshatra): 3°20′.
const double padamArc = nakshatraArc / 4;

/// Normalises any angle into [0, 360).
double norm360(double deg) {
  final r = deg % 360;
  return r < 0 ? r + 360 : r;
}

/// Lord of each rasi, index 0 = Mesham (Aries) … 11 = Meenam (Pisces).
const List<Planet> rasiLords = [
  Planet.mars, // Mesham
  Planet.venus, // Rishabam
  Planet.mercury, // Mithunam
  Planet.moon, // Kadagam
  Planet.sun, // Simmam
  Planet.mercury, // Kanni
  Planet.venus, // Thulam
  Planet.mars, // Viruchigam
  Planet.jupiter, // Dhanusu
  Planet.saturn, // Magaram
  Planet.saturn, // Kumbam
  Planet.jupiter, // Meenam
];

/// Vimshottari order, starting from Ketu (lord of Ashwini).
const List<Planet> vimshottariOrder = [
  Planet.ketu,
  Planet.venus,
  Planet.sun,
  Planet.moon,
  Planet.mars,
  Planet.rahu,
  Planet.jupiter,
  Planet.saturn,
  Planet.mercury,
];

/// Vimshottari maha dasa length in years (sums to 120).
const Map<Planet, int> vimshottariYears = {
  Planet.ketu: 7,
  Planet.venus: 20,
  Planet.sun: 6,
  Planet.moon: 10,
  Planet.mars: 7,
  Planet.rahu: 18,
  Planet.jupiter: 16,
  Planet.saturn: 19,
  Planet.mercury: 17,
};

/// Lord of nakshatra [index] (0 = Ashwini … 26 = Revathi).
Planet nakshatraLord(int index) => vimshottariOrder[index % 9];

/// Exaltation rasi of each planet (nodes are omitted on purpose: Tamil
/// traditions differ on Rahu/Ketu uchcham, so no dignity is claimed).
const Map<Planet, int> exaltationRasi = {
  Planet.sun: 0,
  Planet.moon: 1,
  Planet.mars: 9,
  Planet.mercury: 5,
  Planet.jupiter: 3,
  Planet.venus: 11,
  Planet.saturn: 6,
};

/// Own signs (aatchi) of each planet.
const Map<Planet, List<int>> ownRasis = {
  Planet.sun: [4],
  Planet.moon: [3],
  Planet.mars: [0, 7],
  Planet.mercury: [2, 5],
  Planet.jupiter: [8, 11],
  Planet.venus: [1, 6],
  Planet.saturn: [9, 10],
};

/// Debilitation rasi = exaltation + 6.
int? debilitationRasi(Planet p) {
  final e = exaltationRasi[p];
  return e == null ? null : (e + 6) % 12;
}

/// Dignity of planet [p] placed in [rasi].
Dignity dignityOf(Planet p, int rasi) {
  if (exaltationRasi[p] == rasi) return Dignity.exalted;
  if (debilitationRasi(p) == rasi) return Dignity.debilitated;
  if (ownRasis[p]?.contains(rasi) ?? false) return Dignity.ownSign;
  return Dignity.neutral;
}

/// Combustion orbs (degrees from the Sun). Values follow the classical
/// Surya Siddhanta orbs; Mercury and Venus use smaller orbs when retrograde.
double? combustionOrb(Planet p, {required bool retrograde}) {
  switch (p) {
    case Planet.moon:
      return 12;
    case Planet.mars:
      return 17;
    case Planet.mercury:
      return retrograde ? 12 : 14;
    case Planet.jupiter:
      return 11;
    case Planet.venus:
      return retrograde ? 8 : 10;
    case Planet.saturn:
      return 15;
    case Planet.sun:
    case Planet.rahu:
    case Planet.ketu:
      return null;
  }
}

/// Smallest angular distance between two longitudes (0..180).
double angularDistance(double a, double b) {
  final d = norm360(a - b);
  return d > 180 ? 360 - d : d;
}

/// House number (1..12) of [rasi] counted from [fromRasi] (inclusive).
int houseFrom(int fromRasi, int rasi) => ((rasi - fromRasi) % 12 + 12) % 12 + 1;
