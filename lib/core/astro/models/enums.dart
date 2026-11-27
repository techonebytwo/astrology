/// Core enumerations of the astro engine.
///
/// Everything in `core/astro` is pure Dart (no Flutter imports) so it can be
/// unit-tested headlessly and executed inside background isolates.
library;

/// The nine grahas used in Tamil Jathagam, in traditional order.
enum Planet {
  sun,
  moon,
  mars,
  mercury,
  jupiter,
  venus,
  saturn,
  rahu,
  ketu;

  /// The seven visible planets (Sun to Saturn).
  static const List<Planet> sevenPlanets = [
    sun,
    moon,
    mars,
    mercury,
    jupiter,
    venus,
    saturn,
  ];

  /// Natural benefics used by lunar yogams (Sunapha/Anapha/Adhi...).
  static const List<Planet> naturalBenefics = [mercury, jupiter, venus];

  bool get isNode => this == rahu || this == ketu;
}

/// Ayanamsa (sidereal zodiac offset) options.
enum Ayanamsa { lahiri, raman, kp }

/// How the lunar node (Rahu) is computed. Ketu is always Rahu + 180°.
enum NodeType { mean, trueNode }

/// Length of one Vimshottari dasa year.
enum DasaYearLength {
  /// 365.25 days (default).
  julian(365.25),

  /// 360 days (savana year).
  savana(360);

  DasaYearLength(this.days);

  final double days;
}

/// Gender of the native (used by Porutham to decide bride / groom).
enum Gender { male, female, other }

/// Outcome of a Porutham rule.
enum MatchStatus {
  good(1),
  medium(0.5),
  bad(0);

  MatchStatus(this.score);

  final double score;
}

/// Planetary dignity (strength by sign placement).
enum Dignity { exalted, debilitated, ownSign, neutral }
