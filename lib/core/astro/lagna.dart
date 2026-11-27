import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/navamsa.dart';

/// Computes the Lagnam (sidereal ascendant via `swe_houses_ex`).
LagnaPosition computeLagna(
  Ephemeris eph,
  double jdUt,
  double latitude,
  double longitude,
  Ayanamsa ayanamsa,
) {
  final lon = eph.siderealAscendant(jdUt, latitude, longitude, ayanamsa);
  return lagnaFromLongitude(lon);
}

/// Builds a [LagnaPosition] from a sidereal longitude.
LagnaPosition lagnaFromLongitude(double lon) => LagnaPosition(
  longitude: lon,
  rasi: rasiOf(lon),
  degreeInRasi: degreeInRasi(lon),
  nakshatra: nakshatraOf(lon),
  padam: padamOf(lon),
  navamsaRasi: navamsaRasiOf(lon),
);
