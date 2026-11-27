import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/navamsa.dart';

void main() {
  test('rasi index', () {
    expect(rasiOf(0), 0);
    expect(rasiOf(29.999), 0);
    expect(rasiOf(30), 1);
    expect(rasiOf(359.9), 11);
    expect(rasiOf(-1), 11);
  });

  test('nakshatra and padam', () {
    expect(nakshatraOf(0), 0);
    expect(padamOf(0), 1);
    expect(padamOf(3.34), 2);
    expect(padamOf(13.3), 4);
    expect(nakshatraOf(13.34), 1);
    expect(padamOf(13.34), 1);
    expect(nakshatraOf(359.99), 26);
    expect(padamOf(359.99), 4);
  });

  test('nakshatra lords follow the Vimshottari cycle', () {
    expect(nakshatraLord(0), Planet.ketu);
    expect(nakshatraLord(3), Planet.moon); // Rohini
    expect(nakshatraLord(26), Planet.mercury); // Revathi
  });

  test('navamsa', () {
    expect(navamsaRasiOf(0), 0); // Mesham 1st pada → Mesham
    expect(navamsaRasiOf(30), 9); // Rishabam start → Makaram
    expect(navamsaRasiOf(60), 6); // Mithunam start → Thulam
    expect(navamsaRasiOf(90), 3); // Kadagam start → Kadagam
    expect(navamsaRasiOf(3.34), 1);
  });

  test('DMS split', () {
    final dms = toDms(12.5125);
    expect(dms.d, 12);
    expect(dms.m, 30);
    expect(dms.s, 45);
  });

  test('dignity', () {
    expect(dignityOf(Planet.sun, 0), Dignity.exalted);
    expect(dignityOf(Planet.sun, 6), Dignity.debilitated);
    expect(dignityOf(Planet.sun, 4), Dignity.ownSign);
    expect(dignityOf(Planet.rahu, 1), Dignity.neutral);
  });
}
