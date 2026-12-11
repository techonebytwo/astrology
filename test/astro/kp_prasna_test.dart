import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/kp.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/prasna.dart';

import '../helpers/sweph_host.dart';

void main() {
  late SwissEphemeris eph;
  setUpAll(() async => eph = await initHostEphemeris());

  group('KP sub table', () {
    final t = kpSubTable();

    test('has exactly 249 contiguous subs covering the zodiac', () {
      expect(t.length, 249);
      expect(t.first.start, 0);
      expect(t.last.end, closeTo(360, 1e-9));
      for (var i = 1; i < t.length; i++) {
        expect(t[i].start, closeTo(t[i - 1].end, 1e-9));
        expect(t[i].number, i + 1);
      }
    });

    test('first sub is Mars sign / Ketu star / Ketu sub, 0°46′40″ long', () {
      expect(t.first.signLord, Planet.mars);
      expect(t.first.starLord, Planet.ketu);
      expect(t.first.subLord, Planet.ketu);
      expect(t.first.end, closeTo(nakshatraArc * 7 / 120, 1e-9));
    });

    test('no sub crosses a sign boundary', () {
      for (final s in t) {
        expect((s.start / 30).floor(), ((s.end - 1e-9) / 30).floor());
      }
    });

    test('lords of a longitude', () {
      final l = kpLordsOf(0.5);
      expect(l.signLord, Planet.mars);
      expect(l.starLord, Planet.ketu);
      expect(l.subLord, Planet.ketu);
      // 0.8° is past the Ketu sub (0.7778°) → Venus sub.
      expect(kpLordsOf(0.8).subLord, Planet.venus);
      // Middle of Rohini (lord Moon) in Rishabam.
      final r = kpLordsOf(46);
      expect(r.signLord, Planet.venus);
      expect(r.starLord, Planet.moon);
    });

    test('every sub start reports its own lords', () {
      for (final s in t) {
        final l = kpLordsOf(s.start + 1e-7);
        expect(l.starLord, s.starLord, reason: '#${s.number}');
        expect(l.subLord, s.subLord, reason: '#${s.number}');
        expect(l.signLord, s.signLord, reason: '#${s.number}');
      }
    });
  });

  group('KP horary', () {
    for (final n in [1, 50, 125, 249]) {
      test('number $n', () {
        final c = KpCalculator(eph).horary(
          number: n,
          queryUtc: DateTime.utc(2025, 6, 2, 6),
          latitude: 13.0878,
          longitude: 80.2785,
          localWeekday: DateTime.monday,
        );
        final target = kpSubTable()[n - 1].start;
        expect(c.cusps.first.longitude, closeTo(target, 1e-6));
        expect(
          angularDistance(c.cusps[6].longitude, norm360(target + 180)),
          lessThan(0.01),
        );
        expect(c.cusps.first.lords.subLord, kpSubTable()[n - 1].subLord);
        expect(c.planets.length, 9);
        for (final p in c.planets) {
          expect(p.house, inInclusiveRange(1, 12));
        }
        expect(c.significators.length, 12);
        expect(c.rulingPlanets['dayLord'], Planet.moon);
        final v = c.verdict(KpQuestion.marriage);
        expect(v.cuspSubLord, c.cusps[6].lords.subLord);
      });
    }

    test('rejects numbers outside 1–249', () {
      expect(
        () => KpCalculator(eph).horary(
          number: 250,
          queryUtc: DateTime.utc(2025),
          latitude: 0,
          longitude: 0,
          localWeekday: 1,
        ),
        throwsRangeError,
      );
    });
  });

  group('moment panchang', () {
    test('birth panchang matches the reference Chennai 1950 chart', () {
      final utc = DateTime.utc(1950, 1, 15, 1);
      final p = PanchangamCalculator(eph).atMoment(
        utc: utc,
        zone: 'Asia/Kolkata',
        latitude: 13.0878,
        longitude: 80.2785,
      );
      // Moon 228.518°, Sun 271.155° (reference test) → tithi 26
      // (Krishna Dwadasi), nakshatra Kettai.
      expect(p.tithi, 26);
      expect(p.nakshatra, 17);
      // 06:30 IST on Sunday, before sunrise (06:35 IST per swetest) → the
      // Hindu day is still Saturday, whose sunrise is the previous morning.
      expect(utc.difference(p.sunrise).inHours, inInclusiveRange(23, 24));
      expect(p.vedicWeekday, DateTime.saturday);
      expect(p.tamilDate.month, 9); // Thai
    });

    test('first hora after sunrise belongs to the day lord', () {
      final cal = PanchangamCalculator(eph);
      final today = cal.sunTimes(
        DateTime.utc(2025, 6, 1, 18, 30),
        13.0878,
        80.2785,
      );
      final p = cal.atMoment(
        utc: today.sunrise.add(const Duration(minutes: 10)),
        zone: 'Asia/Kolkata',
        latitude: 13.0878,
        longitude: 80.2785,
      );
      expect(p.vedicWeekday, DateTime.monday);
      expect(p.horaLord, Planet.moon);
      final later = cal.atMoment(
        utc: today.sunrise.add(const Duration(minutes: 70)),
        zone: 'Asia/Kolkata',
        latitude: 13.0878,
        longitude: 80.2785,
      );
      expect(later.horaLord, Planet.saturn); // Moon → Saturn in hora order
    });
  });

  test('prasna chart: Udayam, Arudam and houses from Arudam', () {
    final p = PrasnaCalculator(eph).compute(
      utc: DateTime.utc(2025, 6, 2, 6),
      placeName: 'Chennai',
      latitude: 13.0878,
      longitude: 80.2785,
      zone: 'Asia/Kolkata',
      arudhaRasi: 4,
      settings: const AstroSettings(),
    );
    expect(p.udayaRasi, p.chart.lagna.rasi);
    expect(p.houseFromArudha(4), 1);
    expect(p.houseFromArudha(3), 12);
    expect(p.panchang.vedicWeekday, DateTime.monday);
  });
}
