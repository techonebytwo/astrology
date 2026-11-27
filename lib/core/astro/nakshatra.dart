import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/enums.dart';

/// Rasi index (0 = Mesham) of a sidereal longitude: floor(lon / 30).
int rasiOf(double lon) => (norm360(lon) / 30).floor() % 12;

/// Degree inside the rasi, [0, 30).
double degreeInRasi(double lon) => norm360(lon) % 30;

/// Nakshatra index (0 = Ashwini): floor(lon / 13°20′).
int nakshatraOf(double lon) => (norm360(lon) / nakshatraArc).floor() % 27;

/// Padam 1..4: floor((lon mod 13°20′) / 3°20′) + 1.
int padamOf(double lon) =>
    ((norm360(lon) % nakshatraArc) / padamArc).floor().clamp(0, 3) + 1;

/// Arc already travelled inside the nakshatra, in degrees.
double nakshatraElapsedArc(double lon) => norm360(lon) % nakshatraArc;

/// Remaining arc of the nakshatra, in degrees.
double nakshatraRemainingArc(double lon) =>
    nakshatraArc - nakshatraElapsedArc(lon);

/// Lord of the nakshatra containing [lon].
Planet nakshatraLordOf(double lon) => nakshatraLord(nakshatraOf(lon));

/// Splits degrees into (degrees, minutes, seconds), seconds rounded down.
({int d, int m, int s}) toDms(double degrees) {
  final totalSeconds = (degrees * 3600).floor();
  return (
    d: totalSeconds ~/ 3600,
    m: (totalSeconds % 3600) ~/ 60,
    s: totalSeconds % 60,
  );
}
