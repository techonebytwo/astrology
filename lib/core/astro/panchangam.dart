import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/astro/time_conversion.dart';

/// Rahu Kalam part (1..8 of daytime) by ISO weekday (1 = Monday).
const Map<int, int> rahuKalamPart = {1: 2, 2: 7, 3: 5, 4: 6, 5: 4, 6: 3, 7: 8};

/// Yamagandam part by ISO weekday.
const Map<int, int> yamagandamPart = {1: 4, 2: 3, 3: 2, 4: 1, 5: 7, 6: 6, 7: 5};

/// Kuligai (Gulika) part by ISO weekday.
const Map<int, int> kuligaiPart = {1: 6, 2: 5, 3: 4, 4: 3, 5: 2, 6: 1, 7: 7};

/// Karanam name index for half-tithi [k] (0..59). Name table order:
/// Bava, Balava, Kaulava, Taitila, Garaja, Vanija, Vishti, Shakuni,
/// Chatushpada, Naga, Kimstughna.
int karanamNameIndex(int k) {
  if (k == 0) return 10;
  if (k >= 57) return 7 + (k - 57);
  return (k - 1) % 7;
}

/// 60-year cycle index (0 = Prabhava) of the Tamil year that starts in
/// Gregorian [year] (Prabhava began in April 1987).
int tamilYearIndex(int year) => ((year - 1987) % 60 + 60) % 60;

/// Hora sequence (descending orbital speed) used for planetary hours.
const List<Planet> horaOrder = [
  Planet.sun,
  Planet.venus,
  Planet.mercury,
  Planet.moon,
  Planet.saturn,
  Planet.jupiter,
  Planet.mars,
];

/// Panchangam elements at an exact moment (birth or prasna time).
class MomentPanchang {
  const MomentPanchang({
    required this.tithi,
    required this.nakshatra,
    required this.yogam,
    required this.karanam,
    required this.vedicWeekday,
    required this.horaLord,
    required this.tamilDate,
    required this.sunrise,
  });

  final int tithi;
  final int nakshatra;
  final int yogam;

  /// Index into the karanam name table.
  final int karanam;

  /// ISO weekday of the Hindu day (which begins at sunrise).
  final int vedicWeekday;

  /// Lord of the (equal, one-hour) hora running at the moment.
  final Planet horaLord;
  final TamilDate tamilDate;
  final DateTime sunrise;
}

/// Computes the daily Panchangam.
class PanchangamCalculator {
  PanchangamCalculator(this.eph, {this.ayanamsa = Ayanamsa.lahiri});

  final Ephemeris eph;
  final Ayanamsa ayanamsa;

  double _sun(double jd) =>
      eph.siderealPosition(jd, Planet.sun, ayanamsa, NodeType.mean).longitude;

  double _moon(double jd) =>
      eph.siderealPosition(jd, Planet.moon, ayanamsa, NodeType.mean).longitude;

  double tithiAngle(double jd) => norm360(_moon(jd) - _sun(jd));

  double yogamAngle(double jd) => norm360(_moon(jd) + _sun(jd));

  /// Finds the instant (JD) after [jd] when `floor(angle/arc)` changes,
  /// searching up to [maxDays]. Returns null when not found.
  double? _nextChange(
    double jd,
    double Function(double) angle,
    double arc, {
    double maxDays = 3,
  }) {
    int idx(double t) => (angle(t) / arc).floor();
    final start = idx(jd);
    const step = 1 / 24; // one hour; every element lasts much longer.
    var lo = jd;
    var hi = jd + step;
    while (idx(hi) == start) {
      lo = hi;
      hi += step;
      if (hi - jd > maxDays) return null;
    }
    // Bisect to ~0.1 s.
    while (hi - lo > 1e-6) {
      final mid = (lo + hi) / 2;
      if (idx(mid) == start) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return hi;
  }

  PanchangaElement _element(
    double jd,
    double Function(double) angle,
    double arc,
    int count,
  ) {
    final index = (angle(jd) / arc).floor() % count;
    final end = _nextChange(jd, angle, arc);
    return PanchangaElement(
      index: index,
      endsAt: end == null ? null : eph.fromJulianDayUt(end),
    );
  }

  /// Sunrise/sunset for the local civil date; falls back to 06:00 / 18:00
  /// local time during polar day/night.
  ({DateTime sunrise, DateTime sunset}) sunTimes(
    DateTime localMidnightUtc,
    double latitude,
    double longitude,
  ) {
    final jd0 = eph.julianDayUt(localMidnightUtc);
    final rise = eph.sunEvent(jd0, latitude, longitude, rise: true);
    final riseUtc = rise != null && rise - jd0 < 1
        ? eph.fromJulianDayUt(rise)
        : localMidnightUtc.add(const Duration(hours: 6));
    final set = eph.sunEvent(
      eph.julianDayUt(riseUtc),
      latitude,
      longitude,
      rise: false,
    );
    final setUtc = set != null && set - jd0 < 1.5
        ? eph.fromJulianDayUt(set)
        : localMidnightUtc.add(const Duration(hours: 18));
    return (sunrise: riseUtc, sunset: setUtc);
  }

  /// Tamil solar date for a local civil date. The month begins on the day
  /// the Sun's sidereal ingress (sankranti) happens before sunset; otherwise
  /// on the next day.
  TamilDate tamilDate({
    required int year,
    required int month,
    required int day,
    required String zone,
    required double latitude,
    required double longitude,
  }) {
    final midnight = resolveLocalTime(zone, year, month, day).utc;
    final sunset = sunTimes(midnight, latitude, longitude).sunset;
    final jdSet = eph.julianDayUt(sunset);
    final sunLon = _sun(jdSet);
    final rasi = (sunLon / 30).floor() % 12;
    // Approximate ingress, then refine by bisection.
    final degreesIn = sunLon - rasi * 30;
    var lo = jdSet - degreesIn / 0.9 - 2;
    var hi = jdSet;
    bool inRasi(double t) => (_sun(t) / 30).floor() % 12 == rasi;
    while (inRasi(lo)) {
      lo -= 1;
    }
    while (hi - lo > 1e-6) {
      final mid = (lo + hi) / 2;
      if (inRasi(mid)) {
        hi = mid;
      } else {
        lo = mid;
      }
    }
    final ingressUtc = eph.fromJulianDayUt(hi);
    final ingressLocal = toZoneWallClock(zone, ingressUtc);
    final ingressMidnight = resolveLocalTime(
      zone,
      ingressLocal.year,
      ingressLocal.month,
      ingressLocal.day,
    ).utc;
    final ingressDaySunset = sunTimes(
      ingressMidnight,
      latitude,
      longitude,
    ).sunset;
    var start = DateTime.utc(
      ingressLocal.year,
      ingressLocal.month,
      ingressLocal.day,
    );
    if (!ingressUtc.isBefore(ingressDaySunset)) {
      start = start.add(const Duration(days: 1));
    }
    final today = DateTime.utc(year, month, day);
    final dayNo = today.difference(start).inDays + 1;
    final tamilMonth = rasi; // Mesham → Chithirai.
    final yearStart = (tamilMonth >= 8 && month <= 4) ? year - 1 : year;
    return TamilDate(
      month: tamilMonth,
      day: dayNo,
      yearIndex: tamilYearIndex(yearStart),
    );
  }

  /// Panchangam for a local civil date at a place. Elements are evaluated
  /// at local sunrise (the traditional reference) with their end times.
  Panchangam compute({
    required int year,
    required int month,
    required int day,
    required String zone,
    required double latitude,
    required double longitude,
  }) {
    final midnight = resolveLocalTime(zone, year, month, day).utc;
    final sun = sunTimes(midnight, latitude, longitude);
    final jdRise = eph.julianDayUt(sun.sunrise);
    final weekday = DateTime.utc(year, month, day).weekday;
    final dayLength = sun.sunset.difference(sun.sunrise);
    final part = Duration(microseconds: dayLength.inMicroseconds ~/ 8);

    TimeWindow partWindow(int n) => TimeWindow(
      start: sun.sunrise.add(part * (n - 1)),
      end: sun.sunrise.add(part * n),
    );

    final rahu = rahuKalamPart[weekday]!;
    final yama = yamagandamPart[weekday]!;
    final kuli = kuligaiPart[weekday]!;
    final nalla = <TimeWindow>[];
    for (var n = 1; n <= 8; n++) {
      if (n == rahu || n == yama || n == kuli) continue;
      final w = partWindow(n);
      if (nalla.isNotEmpty && nalla.last.end == w.start) {
        nalla[nalla.length - 1] = TimeWindow(
          start: nalla.last.start,
          end: w.end,
        );
      } else {
        nalla.add(w);
      }
    }
    final muhurta = Duration(microseconds: dayLength.inMicroseconds ~/ 15);

    final karanaK = (tithiAngle(jdRise) / 6).floor() % 60;
    final karanaEnd = _nextChange(jdRise, tithiAngle, 6);

    return Panchangam(
      localDate: DateTime.utc(year, month, day),
      weekday: weekday,
      tamilDate: tamilDate(
        year: year,
        month: month,
        day: day,
        zone: zone,
        latitude: latitude,
        longitude: longitude,
      ),
      tithi: _element(jdRise, tithiAngle, 12, 30),
      nakshatra: _element(jdRise, _moon, nakshatraArc, 27),
      yogam: _element(jdRise, yogamAngle, nakshatraArc, 27),
      karanam: PanchangaElement(
        index: karanamNameIndex(karanaK),
        endsAt: karanaEnd == null ? null : eph.fromJulianDayUt(karanaEnd),
      ),
      sunrise: sun.sunrise,
      sunset: sun.sunset,
      rahuKalam: partWindow(rahu),
      yamagandam: partWindow(yama),
      kuligai: partWindow(kuli),
      nallaNeram: nalla,
      abhijit: TimeWindow(
        start: sun.sunrise.add(muhurta * 7),
        end: sun.sunrise.add(muhurta * 8),
      ),
    );
  }

  /// Panchangam at an exact UTC moment at a place.
  MomentPanchang atMoment({
    required DateTime utc,
    required String zone,
    required double latitude,
    required double longitude,
  }) {
    final jd = eph.julianDayUt(utc);
    final wall = toZoneWallClock(zone, utc);
    var day = DateTime.utc(wall.year, wall.month, wall.day);
    var midnight = resolveLocalTime(zone, day.year, day.month, day.day).utc;
    var sunrise = sunTimes(midnight, latitude, longitude).sunrise;
    if (utc.isBefore(sunrise)) {
      // Before sunrise the Hindu day is still the previous one.
      day = day.subtract(const Duration(days: 1));
      midnight = resolveLocalTime(zone, day.year, day.month, day.day).utc;
      sunrise = sunTimes(midnight, latitude, longitude).sunrise;
    }
    final weekday = day.weekday;
    final hoursSinceRise = utc.difference(sunrise).inMinutes ~/ 60;
    final first = horaOrder.indexOf(weekdayLordOf(weekday));
    return MomentPanchang(
      tithi: (tithiAngle(jd) / 12).floor() % 30,
      nakshatra: (_moon(jd) / nakshatraArc).floor() % 27,
      yogam: (yogamAngle(jd) / nakshatraArc).floor() % 27,
      karanam: karanamNameIndex((tithiAngle(jd) / 6).floor() % 60),
      vedicWeekday: weekday,
      horaLord: horaOrder[(first + hoursSinceRise) % 7],
      tamilDate: tamilDate(
        year: wall.year,
        month: wall.month,
        day: wall.day,
        zone: zone,
        latitude: latitude,
        longitude: longitude,
      ),
      sunrise: sunrise,
    );
  }
}

/// Lord of an ISO weekday (1 = Monday → Moon … 7 = Sunday → Sun).
Planet weekdayLordOf(int isoWeekday) => const [
  Planet.moon,
  Planet.mars,
  Planet.mercury,
  Planet.jupiter,
  Planet.venus,
  Planet.saturn,
  Planet.sun,
][isoWeekday - 1];
