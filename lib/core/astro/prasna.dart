import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/time_conversion.dart';

/// A prasna (horary) chart: the chart of the moment the question is asked
/// (Udayam = rising sign), the Arudam chosen by the querent, and the
/// Panchangam / hora of that moment.
///
/// Only the astronomical frame is computed. Interpretive systems (Prasna
/// Marga, Ashtamangala, Chathra, Jamakol) are deliberately not implemented.
class PrasnaChart {
  const PrasnaChart({
    required this.chart,
    required this.arudhaRasi,
    required this.panchang,
  });

  final JathagamChart chart;

  /// Rasi chosen by the querent (0 = Mesham).
  final int arudhaRasi;
  final MomentPanchang panchang;

  int get udayaRasi => chart.lagna.rasi;

  /// House of [rasi] counted from the Arudam (1..12).
  int houseFromArudha(int rasi) => (rasi - arudhaRasi) % 12 + 1;
}

class PrasnaCalculator {
  const PrasnaCalculator(this.eph);

  final Ephemeris eph;

  PrasnaChart compute({
    required DateTime utc,
    required String placeName,
    required double latitude,
    required double longitude,
    required String zone,
    required int arudhaRasi,
    required AstroSettings settings,
  }) {
    final wall = toZoneWallClock(zone, utc);
    final birth = BirthData(
      name: 'Prasna',
      gender: Gender.other,
      year: wall.year,
      month: wall.month,
      day: wall.day,
      hour: wall.hour,
      minute: wall.minute,
      second: wall.second,
      placeName: placeName,
      latitude: latitude,
      longitude: longitude,
      timeZone: zone,
    );
    final chart = ChartCalculator(eph)
        .computeAt(birth, settings, utc, offsetAt(zone, utc));
    final panchang = PanchangamCalculator(
      eph,
      ayanamsa: settings.ayanamsa,
    ).atMoment(utc: utc, zone: zone, latitude: latitude, longitude: longitude);
    return PrasnaChart(
      chart: chart,
      arudhaRasi: arudhaRasi,
      panchang: panchang,
    );
  }
}
