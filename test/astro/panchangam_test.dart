import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/time_conversion.dart';

import '../helpers/sweph_host.dart';

void main() {
  late SwissEphemeris eph;
  setUpAll(() async => eph = await initHostEphemeris());

  const chennai = (lat: 13.0878, lon: 80.2785, zone: 'Asia/Kolkata');

  test('weekday kalam tables (classic 06:00 sunrise layout)', () {
    // Monday Rahu 07:30–09:00 = 2nd part, Sunday 16:30–18:00 = 8th part.
    expect(rahuKalamPart[1], 2);
    expect(rahuKalamPart[7], 8);
    expect(yamagandamPart[4], 1);
    expect(kuligaiPart[6], 1);
  });

  test('karanam mapping', () {
    expect(karanamNameIndex(0), 10); // Kimstughna
    expect(karanamNameIndex(1), 0); // Bava
    expect(karanamNameIndex(7), 6); // Vishti
    expect(karanamNameIndex(8), 0);
    expect(karanamNameIndex(56), 6);
    expect(karanamNameIndex(57), 7); // Shakuni
    expect(karanamNameIndex(59), 9); // Naga
  });

  test('Tamil year cycle', () {
    expect(tamilYearIndex(1987), 0); // Prabhava
    expect(tamilYearIndex(2024), 37); // Krodhi
    expect(tamilYearIndex(2047), 0);
  });

  test('Puthandu (Chithirai 1) 2024 and 2025 fall on 14 April', () {
    final calc = PanchangamCalculator(eph);
    for (final y in [2024, 2025]) {
      final d = calc.tamilDate(
        year: y,
        month: 4,
        day: 14,
        zone: chennai.zone,
        latitude: chennai.lat,
        longitude: chennai.lon,
      );
      expect(d.month, 0, reason: '$y');
      expect(d.day, 1, reason: '$y');
      expect(d.yearIndex, tamilYearIndex(y));
    }
    // 13 April 2024 is still Panguni.
    final before = calc.tamilDate(
      year: 2024,
      month: 4,
      day: 13,
      zone: chennai.zone,
      latitude: chennai.lat,
      longitude: chennai.lon,
    );
    expect(before.month, 11);
    expect(before.day, greaterThanOrEqualTo(29));
  });

  test('daily panchangam is self-consistent', () {
    final p = PanchangamCalculator(eph).compute(
      year: 2025,
      month: 6,
      day: 2,
      zone: chennai.zone,
      latitude: chennai.lat,
      longitude: chennai.lon,
    );
    final riseLocal = toZoneWallClock(chennai.zone, p.sunrise);
    final setLocal = toZoneWallClock(chennai.zone, p.sunset);
    // Chennai in early June: sunrise ≈ 05:41, sunset ≈ 18:32 IST.
    expect(riseLocal.hour, 5);
    expect(riseLocal.minute, inInclusiveRange(38, 48));
    expect(setLocal.hour, 18);
    expect(setLocal.minute, inInclusiveRange(25, 37));
    expect(p.weekday, DateTime.monday);
    // Rahu Kalam on Monday is the 2nd eighth of the day.
    final part = p.sunset.difference(p.sunrise) ~/ 8;
    expect(p.rahuKalam.start.difference(p.sunrise).inSeconds, part.inSeconds);
    expect(p.tithi.index, inInclusiveRange(0, 29));
    expect(p.nakshatra.index, inInclusiveRange(0, 26));
    expect(p.tithi.endsAt!.isAfter(p.sunrise), isTrue);
    expect(p.nakshatra.endsAt!.isAfter(p.sunrise), isTrue);
    // Nalla neram never overlaps the inauspicious windows.
    for (final w in p.nallaNeram) {
      for (final bad in [p.rahuKalam, p.yamagandam, p.kuligai]) {
        expect(w.start.isBefore(bad.end) && bad.start.isBefore(w.end), isFalse);
      }
    }
  });

  test('sunrise matches swetest within a minute', () {
    // swetest -b2.6.2025 -rise -geopos80.2785,13.0878,0 → 00:11:25.6 UT
    // (05:41:25 IST), set 13:02:26.5 UT, for upper limb with refraction.
    final p = PanchangamCalculator(eph).compute(
      year: 2025,
      month: 6,
      day: 2,
      zone: chennai.zone,
      latitude: chennai.lat,
      longitude: chennai.lon,
    );
    final expected = DateTime.utc(2025, 6, 2, 0, 11, 26);
    expect(p.sunrise.difference(expected).inSeconds.abs(), lessThan(60));
  });
}
