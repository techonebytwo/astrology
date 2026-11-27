import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _tzReady = false;

/// Loads the full IANA database (with historical offsets). Idempotent and
/// cheap after the first call in each isolate.
void ensureTimeZones() {
  if (_tzReady) return;
  tzdata.initializeTimeZones();
  _tzReady = true;
}

/// Result of resolving a local civil time.
class ResolvedTime {
  const ResolvedTime(this.utc, this.offset);

  final DateTime utc;
  final Duration offset;
}

/// Converts the local birth time into UTC using the historical offset that
/// applied on that date in the given IANA zone (e.g. India's 1942–45 war
/// time, or DST abroad).
ResolvedTime resolveBirthTime(BirthData b) => resolveLocalTime(
  b.timeZone,
  b.year,
  b.month,
  b.day,
  b.hour,
  b.minute,
  b.second,
);

ResolvedTime resolveLocalTime(
  String zone,
  int year,
  int month,
  int day, [
  int hour = 0,
  int minute = 0,
  int second = 0,
]) {
  ensureTimeZones();
  final loc = tz.getLocation(zone);
  final local = tz.TZDateTime(loc, year, month, day, hour, minute, second);
  return ResolvedTime(local.toUtc(), local.timeZoneOffset);
}

/// UTC offset of [zone] at the instant [utc].
Duration offsetAt(String zone, DateTime utc) {
  ensureTimeZones();
  return tz.TZDateTime.from(utc, tz.getLocation(zone)).timeZoneOffset;
}

/// Wall-clock time in [zone] for [utc], returned as a "floating" DateTime
/// whose fields are the local fields (marked UTC to avoid device-zone math).
DateTime toZoneWallClock(String zone, DateTime utc) {
  final o = offsetAt(zone, utc);
  final w = utc.toUtc().add(o);
  return DateTime.utc(w.year, w.month, w.day, w.hour, w.minute, w.second);
}

/// Whether [zone] is a known IANA zone.
bool isValidZone(String zone) {
  ensureTimeZones();
  try {
    tz.getLocation(zone);
    return true;
  } on tz.LocationNotFoundException {
    return false;
  }
}

/// All IANA zone names, sorted.
List<String> allZoneNames() {
  ensureTimeZones();
  return tz.timeZoneDatabase.locations.keys.toList()..sort();
}
