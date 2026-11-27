import 'package:intl/intl.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/time_conversion.dart';

/// "+05:30" style offset.
String formatOffset(Duration offset) {
  final sign = offset.isNegative ? '−' : '+';
  final m = offset.inMinutes.abs();
  return '$sign${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
}

/// 12° 30′ 45″
String formatDms(double degrees) {
  final d = toDms(degrees);
  return '${d.d}° ${d.m.toString().padLeft(2, '0')}′ ${d.s.toString().padLeft(2, '0')}″';
}

/// Local clock time at [zone] for a UTC instant, e.g. "6:02 AM".
String formatTimeAt(DateTime utc, String zone, String locale) {
  final wall = toZoneWallClock(zone, utc);
  return DateFormat.jm(locale).format(wall);
}

/// Date like "15 Jan 1950" in the locale.
String formatDate(DateTime date, String locale) =>
    DateFormat.yMMMd(locale).format(date);

/// Date and time of a UTC instant shown at [zone].
String formatDateAt(DateTime utc, String zone, String locale) =>
    DateFormat.yMMMd(locale).format(toZoneWallClock(zone, utc));

/// Birth date/time from raw fields (already local).
String formatBirth(
  int y,
  int m,
  int d,
  int h,
  int mi,
  String locale, {
  bool timeUnknown = false,
}) {
  final dt = DateTime(y, m, d, h, mi);
  final date = DateFormat.yMMMd(locale).format(dt);
  if (timeUnknown) return date;
  return '$date · ${DateFormat.jm(locale).format(dt)}';
}

/// Breaks a fractional number of years into y / m / d (30.4375-day months).
({int years, int months, int days}) splitYears(double years, double yearDays) {
  final totalDays = years * yearDays;
  final y = (totalDays / yearDays).floor();
  final rem = totalDays - y * yearDays;
  final monthDays = yearDays / 12;
  final m = (rem / monthDays).floor();
  final d = (rem - m * monthDays).floor();
  return (years: y, months: m, days: d);
}
