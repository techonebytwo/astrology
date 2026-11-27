import 'dart:isolate';

import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/astro/panchangam.dart';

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
}
