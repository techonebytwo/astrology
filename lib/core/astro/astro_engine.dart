import 'dart:isolate';

import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/kp.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/prasna.dart';
import 'package:jathagam/core/astro/time_conversion.dart';

/// Runs heavy calculations in background isolates (`Isolate.run`) so that
/// the UI never drops frames. Each worker isolate initialises its own Swiss
/// Ephemeris binding against the already-copied ephemeris directory.
class AstroEngine {
  const AstroEngine({required this.epheDir, this.modulePath});

  /// Directory with `sepl_18.se1`, `semo_18.se1`, `seas_18.se1`.
  final String epheDir;

  /// Optional explicit native library path (host tests).
  final String? modulePath;

  Future<JathagamChart> chart(BirthData birth, AstroSettings settings) {
    final dir = epheDir;
    final module = modulePath;
    return Isolate.run(() async {
      final eph = await SwissEphemeris.initialize(
        epheDir: dir,
        modulePath: module,
      );
      return ChartCalculator(eph).compute(birth, settings);
    }, debugName: 'jathagam-chart');
  }

  Future<Panchangam> panchangam({
    required DateTime localDate,
    required String zone,
    required double latitude,
    required double longitude,
    required AstroSettings settings,
  }) {
    final dir = epheDir;
    final module = modulePath;
    return Isolate.run(() async {
      final eph = await SwissEphemeris.initialize(
        epheDir: dir,
        modulePath: module,
      );
      return PanchangamCalculator(eph, ayanamsa: settings.ayanamsa).compute(
        year: localDate.year,
        month: localDate.month,
        day: localDate.day,
        zone: zone,
        latitude: latitude,
        longitude: longitude,
      );
    }, debugName: 'jathagam-panchangam');
  }

  Future<T> _run<T>(T Function(SwissEphemeris eph) job, String name) {
    final dir = epheDir;
    final module = modulePath;
    return Isolate.run(() async {
      final eph = await SwissEphemeris.initialize(
        epheDir: dir,
        modulePath: module,
      );
      return job(eph);
    }, debugName: name);
  }

  /// Panchangam at the moment of birth.
  Future<MomentPanchang> birthPanchang(BirthData b, AstroSettings settings) =>
      _run((eph) {
        final utc = resolveBirthTime(b).utc;
        return PanchangamCalculator(eph, ayanamsa: settings.ayanamsa).atMoment(
          utc: utc,
          zone: b.timeZone,
          latitude: b.latitude,
          longitude: b.longitude,
        );
      }, 'jathagam-birth-panchang');

  /// KP horary chart for a number 1–249 asked at [utc].
  Future<KpChart> kpHorary({
    required int number,
    required DateTime utc,
    required double latitude,
    required double longitude,
    required String zone,
  }) => _run((eph) {
    final weekday = PanchangamCalculator(eph)
        .atMoment(
          utc: utc,
          zone: zone,
          latitude: latitude,
          longitude: longitude,
        )
        .vedicWeekday;
    return KpCalculator(eph).horary(
      number: number,
      queryUtc: utc,
      latitude: latitude,
      longitude: longitude,
      localWeekday: weekday,
    );
  }, 'jathagam-kp');

  /// Prasna chart for the moment [utc].
  Future<PrasnaChart> prasna({
    required DateTime utc,
    required String placeName,
    required double latitude,
    required double longitude,
    required String zone,
    required int arudhaRasi,
    required AstroSettings settings,
  }) => _run(
    (eph) => PrasnaCalculator(eph).compute(
      utc: utc,
      placeName: placeName,
      latitude: latitude,
      longitude: longitude,
      zone: zone,
      arudhaRasi: arudhaRasi,
      settings: settings,
    ),
    'jathagam-prasna',
  );
}
