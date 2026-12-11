import 'dart:io';
import 'dart:typed_data';

import 'package:jathagam/core/astro/ayanamsa.dart';
import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:path/path.dart' as p;
import 'package:sweph/sweph.dart';

/// Ephemeris files bundled with the app (Swiss Ephemeris, 1800–2399 CE).
const List<String> ephemerisFileNames = [
  'sepl_18.se1',
  'semo_18.se1',
  'seas_18.se1',
];

/// Position of a body returned by the ephemeris.
class BodyPosition {
  const BodyPosition(this.longitude, this.speed);

  /// Ecliptic longitude in degrees.
  final double longitude;

  /// Speed in longitude, degrees per day.
  final double speed;
}

/// Abstraction over the astronomical backend so that the rest of the engine
/// stays deterministic and testable.
abstract interface class Ephemeris {
  /// Julian day (UT) for a UTC instant.
  double julianDayUt(DateTime utc);

  /// UTC instant for a Julian day (UT).
  DateTime fromJulianDayUt(double jd);

  /// Ayanamsa value in degrees.
  double ayanamsa(double jdUt, Ayanamsa ayanamsa);

  /// Sidereal position of a graha (Ketu = Rahu + 180°).
  BodyPosition siderealPosition(
    double jdUt,
    Planet planet,
    Ayanamsa ayanamsa,
    NodeType nodeType,
  );

  /// Sidereal ascendant (Lagnam) in degrees.
  double siderealAscendant(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  );

  /// Sidereal Porphyry cusps (= Sripati bhava madhya), 12 values.
  List<double> sripatiMadhya(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  );

  /// Sidereal Placidus cusps (houses 1..12) — used by KP.
  List<double> placidusCusps(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  );

  /// Next sunrise (or sunset when [rise] is false) after [jdUt], or null for
  /// polar day / night.
  double? sunEvent(
    double jdUt,
    double latitude,
    double longitude, {
    required bool rise,
  });
}

/// Loads bytes of a bundled ephemeris asset. In the app this is backed by
/// `rootBundle`; in tests and background isolates by the file system.
typedef EpheBytesLoader = Future<Uint8List> Function(String fileName);

/// Swiss Ephemeris implementation via the `sweph` FFI package.
class SwissEphemeris implements Ephemeris {
  SwissEphemeris._();

  static SwissEphemeris? _instance;
  static String? _epheDir;

  /// Directory holding the ephemeris files after [initialize].
  static String? get epheDirectory => _epheDir;

  /// Initialises Swiss Ephemeris for the current isolate.
  ///
  /// [epheDir] is the writable directory where ephemeris files live (copied
  /// there once on first launch). If a file is missing it is obtained through
  /// [loader]. [modulePath] overrides the native library location (tests).
  static Future<SwissEphemeris> initialize({
    required String epheDir,
    EpheBytesLoader? loader,
    String? modulePath,
  }) async {
    if (_instance != null && _epheDir == epheDir) return _instance!;
    final missing = ephemerisFileNames
        .where((f) => !File(p.join(epheDir, f)).existsSync())
        .toList();
    if (missing.isNotEmpty && loader == null) {
      throw StateError('Ephemeris files missing in $epheDir: $missing');
    }
    await Sweph.init(
      modulePath: modulePath,
      epheFilesPath: epheDir,
      epheAssets: ephemerisFileNames,
      assetLoader: _EpheAssetLoader(epheDir, loader),
    );
    _epheDir = epheDir;
    return _instance = SwissEphemeris._();
  }

  static final SwephFlag _flags =
      SwephFlag.SEFLG_SWIEPH | SwephFlag.SEFLG_SPEED;

  void _setMode(Ayanamsa a) {
    Sweph.swe_set_sid_mode(siderealModeFor(a));
  }

  @override
  double julianDayUt(DateTime utc) {
    final u = utc.toUtc();
    final hours =
        u.hour +
        u.minute / 60 +
        (u.second + u.millisecond / 1000 + u.microsecond / 1e6) / 3600;
    return Sweph.swe_julday(
      u.year,
      u.month,
      u.day,
      hours,
      CalendarType.SE_GREG_CAL,
    );
  }

  @override
  DateTime fromJulianDayUt(double jd) =>
      Sweph.swe_revjul(jd, CalendarType.SE_GREG_CAL).toUtc();

  @override
  double ayanamsa(double jdUt, Ayanamsa ayanamsa) {
    _setMode(ayanamsa);
    return Sweph.swe_get_ayanamsa_ex_ut(jdUt, SwephFlag.SEFLG_SWIEPH);
  }

  @override
  BodyPosition siderealPosition(
    double jdUt,
    Planet planet,
    Ayanamsa ayanamsa,
    NodeType nodeType,
  ) {
    _setMode(ayanamsa);
    final body = switch (planet) {
      Planet.sun => HeavenlyBody.SE_SUN,
      Planet.moon => HeavenlyBody.SE_MOON,
      Planet.mars => HeavenlyBody.SE_MARS,
      Planet.mercury => HeavenlyBody.SE_MERCURY,
      Planet.jupiter => HeavenlyBody.SE_JUPITER,
      Planet.venus => HeavenlyBody.SE_VENUS,
      Planet.saturn => HeavenlyBody.SE_SATURN,
      Planet.rahu || Planet.ketu =>
        nodeType == NodeType.mean
            ? HeavenlyBody.SE_MEAN_NODE
            : HeavenlyBody.SE_TRUE_NODE,
    };
    final c = Sweph.swe_calc_ut(jdUt, body, _flags | SwephFlag.SEFLG_SIDEREAL);
    final lon = planet == Planet.ketu
        ? norm360(c.longitude + 180)
        : norm360(c.longitude);
    return BodyPosition(lon, c.speedInLongitude);
  }

  @override
  double siderealAscendant(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  ) {
    _setMode(ayanamsa);
    final h = Sweph.swe_houses_ex(
      jdUt,
      SwephFlag.SEFLG_SIDEREAL,
      latitude,
      longitude,
      Hsys.P,
    );
    return norm360(h.ascmc[0]);
  }

  @override
  List<double> sripatiMadhya(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  ) {
    _setMode(ayanamsa);
    final h = Sweph.swe_houses_ex(
      jdUt,
      SwephFlag.SEFLG_SIDEREAL,
      latitude,
      longitude,
      Hsys.O,
    );
    // cusps[0] is unused by Swiss Ephemeris; houses are 1..12.
    return [for (var i = 1; i <= 12; i++) norm360(h.cusps[i])];
  }

  @override
  List<double> placidusCusps(
    double jdUt,
    double latitude,
    double longitude,
    Ayanamsa ayanamsa,
  ) {
    _setMode(ayanamsa);
    final h = Sweph.swe_houses_ex(
      jdUt,
      SwephFlag.SEFLG_SIDEREAL,
      latitude,
      longitude,
      Hsys.P,
    );
    return [for (var i = 1; i <= 12; i++) norm360(h.cusps[i])];
  }

  @override
  double? sunEvent(
    double jdUt,
    double latitude,
    double longitude, {
    required bool rise,
  }) {
    try {
      return Sweph.swe_rise_trans(
        jdUt,
        HeavenlyBody.SE_SUN,
        SwephFlag.SEFLG_SWIEPH,
        rise ? RiseSetTransitFlag.SE_CALC_RISE : RiseSetTransitFlag.SE_CALC_SET,
        GeoPosition(longitude, latitude),
        1013.25,
        15,
      );
    } on Exception {
      return null;
    }
  }
}

class _EpheAssetLoader with AssetLoader {
  _EpheAssetLoader(this.dir, this.loader);

  final String dir;
  final EpheBytesLoader? loader;

  @override
  Future<Uint8List> load(String assetPath) {
    // Files already present are never overwritten by sweph, so avoid reading
    // megabytes of data needlessly.
    if (File(p.join(dir, assetPath)).existsSync()) {
      return Future.value(Uint8List(0));
    }
    return loader!(assetPath);
  }
}
