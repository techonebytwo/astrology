import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham.dart';
import 'package:jathagam/core/astro/porutham_extra.dart';

DasaPeriod md(Planet lord, int y0, int y1) => DasaPeriod(
  lord: lord,
  level: 1,
  start: DateTime.utc(y0),
  end: DateTime.utc(y1),
);

void main() {
  group('Nakshatra Porutham table', () {
    test('lists 27 stars plus the 9 that span two rasis', () {
      final t = nakshatraPoruthamTable(nakshatra: 0, rasi: 0);
      expect(t.length, 36);
      expect(rasisOfNakshatra(2), [0, 1]); // Karthigai: Mesham / Rishabam
      expect(rasisOfNakshatra(0), [0]);
    });

    test('same-rajju stars are never better than Adhamam', () {
      for (final e in nakshatraPoruthamTable(nakshatra: 0, rasi: 0)) {
        if (PoruthamTables.rajju[e.nakshatra] == PoruthamTables.rajju[0]) {
          expect(e.grade, StarGrade.adhamam);
          expect(e.rajjuOk, isFalse);
        }
      }
    });

    test('grades agree with the full porutham result', () {
      for (final e in nakshatraPoruthamTable(nakshatra: 12, rasi: 5)) {
        final r = matchPorutham(
          bride: const PoruthamPartner(nakshatra: 12, rasi: 5),
          groom: PoruthamPartner(nakshatra: e.nakshatra, rasi: e.rasi),
        );
        expect(e.score, r.score);
        expect(e.grade, gradeOf(r));
      }
    });

    test('groom-side table swaps the roles', () {
      final g = nakshatraPoruthamTable(nakshatra: 3, rasi: 1, forGroom: true);
      final e = g.firstWhere((m) => m.nakshatra == 21);
      final r = matchPorutham(
        bride: PoruthamPartner(nakshatra: 21, rasi: e.rasi),
        groom: const PoruthamPartner(nakshatra: 3, rasi: 1),
      );
      expect(e.score, r.score);
    });
  });

  group('Dasa-Bhukti Porutham', () {
    final ref = DateTime.utc(2026);

    test('flags maha dasa changes within a year of each other', () {
      final r = dasaPorutham(
        bride: [md(Planet.venus, 2010, 2030), md(Planet.sun, 2030, 2036)],
        groom: [md(Planet.rahu, 2012, 2030), md(Planet.jupiter, 2030, 2046)],
        reference: ref,
      );
      expect(r.sandhis, hasLength(1));
      expect(r.status, MatchStatus.bad);
    });

    test('same maha dasa running is medium', () {
      final r = dasaPorutham(
        bride: [md(Planet.saturn, 2020, 2039), md(Planet.mercury, 2039, 2056)],
        groom: [md(Planet.saturn, 2015, 2034), md(Planet.mercury, 2034, 2051)],
        reference: ref,
      );
      expect(r.sameMahaDasa, isTrue);
      expect(r.sandhis, isEmpty);
      expect(r.status, MatchStatus.medium);
    });

    test('distinct dasas with distant changes are good', () {
      final r = dasaPorutham(
        bride: [md(Planet.moon, 2020, 2030), md(Planet.mars, 2030, 2037)],
        groom: [md(Planet.venus, 2016, 2036), md(Planet.sun, 2036, 2042)],
        reference: ref,
      );
      expect(r.status, MatchStatus.good);
      expect(r.brideUpcoming.map((e) => e.lord), [Planet.mars]);
      expect(r.groomUpcoming.map((e) => e.lord), [Planet.sun]);
    });
  });
}
