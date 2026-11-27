import 'package:jathagam/core/astro/models/enums.dart';
import 'package:sweph/sweph.dart';

/// Maps the app's ayanamsa options onto Swiss Ephemeris sidereal modes.
///
/// * Lahiri (Chitrapaksha) — `SE_SIDM_LAHIRI`, the Indian national standard.
/// * Raman — `SE_SIDM_RAMAN` (B. V. Raman).
/// * KP — `SE_SIDM_KRISHNAMURTI` (K. S. Krishnamurti).
SiderealMode siderealModeFor(Ayanamsa a) => switch (a) {
  Ayanamsa.lahiri => SiderealMode.SE_SIDM_LAHIRI,
  Ayanamsa.raman => SiderealMode.SE_SIDM_RAMAN,
  Ayanamsa.kp => SiderealMode.SE_SIDM_KRISHNAMURTI,
};
