import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham.dart';

// Nakshatra indices used below.
const ashwini = 0;
const bharani = 1;
const karthigai = 2;
const rohini = 3;
const mrigasirisham = 4;
const thiruvathirai = 5;
const punarpoosam = 6;
const poosam = 7;
const ayilyam = 8;
const magam = 9;
const pooram = 10;
const uthiram = 11;
const hastham = 12;
const chithirai = 13;
const swathi = 14;
const visakam = 15;
const anusham = 16;
const kettai = 17;
const moolam = 18;
const pooradam = 19;
const uthiradam = 20;
const thiruvonam = 21;
const avittam = 22;
const sathayam = 23;
const poorattathi = 24;
const uthirattathi = 25;
const revathi = 26;

void main() {
  group('counting', () {
    test('star count is inclusive and wraps', () {
      expect(starCount(ashwini, ashwini), 1);
      expect(starCount(ashwini, bharani), 2);
      expect(starCount(revathi, ashwini), 2);
      expect(starCount(bharani, ashwini), 27);
    });
    test('rasi count is inclusive and wraps', () {
      expect(rasiCount(0, 6), 7);
      expect(rasiCount(11, 0), 2);
      expect(rasiCount(0, 0), 1);
    });
  });

  group('Dinam', () {
    test('count mod 9 in {0,2,4,6,8} is good', () {
      for (var c = 1; c <= 27; c++) {
        final groom = (c - 1) % 27;
        final r = dinamPorutham(ashwini, groom);
        final expected = const {0, 2, 4, 6, 8}.contains(c % 9);
        expect(r.status == MatchStatus.good, expected, reason: 'count $c');
        expect(r.params['count'], c);
      }
    });
  });

  group('Ganam', () {
    test('table has 9 stars per gana', () {
      for (final g in Gana.values) {
        expect(PoruthamTables.gana.where((e) => e == g).length, 9);
      }
    });
    test('same gana is good', () {
      expect(ganamPorutham(ashwini, revathi).status, MatchStatus.good);
      expect(ganamPorutham(karthigai, sathayam).status, MatchStatus.good);
    });
    test('deva–manushya is medium', () {
      expect(ganamPorutham(ashwini, bharani).status, MatchStatus.medium);
      expect(ganamPorutham(bharani, ashwini).status, MatchStatus.medium);
    });
    test('any pairing with rakshasa is bad', () {
      expect(ganamPorutham(ashwini, karthigai).status, MatchStatus.bad);
      expect(ganamPorutham(magam, rohini).status, MatchStatus.bad);
    });
  });

  group('Mahendram', () {
    test('good only for 4,7,10,…,25', () {
      const good = {4, 7, 10, 13, 16, 19, 22, 25};
      for (var c = 1; c <= 27; c++) {
        final r = mahendramPorutham(ashwini, c - 1);
        expect(r.status == MatchStatus.good, good.contains(c), reason: '$c');
      }
    });
  });

  group('Stree Deergham', () {
    test('>13 good, 8–13 medium, else bad', () {
      for (var c = 1; c <= 27; c++) {
        final r = streeDeerghamPorutham(ashwini, c - 1);
        final expected = c > 13
            ? MatchStatus.good
            : c >= 8
            ? MatchStatus.medium
            : MatchStatus.bad;
        expect(r.status, expected, reason: '$c');
      }
    });
  });

  group('Yoni', () {
    test('every enemy pair is bad in both directions', () {
      const pairs = [
        (ashwini, hastham), // horse–buffalo
        (bharani, avittam), // elephant–lion
        (karthigai, pooradam), // goat–monkey
        (rohini, uthiradam), // serpent–mongoose
        (thiruvathirai, anusham), // dog–deer
        (punarpoosam, magam), // cat–rat
        (uthiram, chithirai), // cow–tiger
      ];
      for (final (a, b) in pairs) {
        expect(yoniPorutham(a, b).status, MatchStatus.bad);
        expect(yoniPorutham(b, a).status, MatchStatus.bad);
      }
    });
    test('same animal is good, others medium', () {
      expect(yoniPorutham(ashwini, sathayam).status, MatchStatus.good);
      expect(yoniPorutham(ashwini, bharani).status, MatchStatus.medium);
    });
    test('animals match the specification', () {
      expect(PoruthamTables.yoni[mrigasirisham], Yoni.serpent);
      expect(PoruthamTables.yoni[moolam], Yoni.dog);
      expect(PoruthamTables.yoni[poorattathi], Yoni.lion);
      expect(PoruthamTables.yoni[revathi], Yoni.elephant);
    });
  });

  group('Rasi', () {
    test('7th is best, same rasi good', () {
      expect(rasiPorutham(0, 6).status, MatchStatus.good);
      expect(rasiPorutham(0, 6).reason, 'best');
      expect(rasiPorutham(4, 4).status, MatchStatus.good);
    });
    test('2/12 and 6/8 are bad without exception', () {
      // Mesham (Mars) → Rishabam (Venus): 2, lords neutral.
      expect(rasiPorutham(0, 1).status, MatchStatus.bad);
      // Simmam (Sun) → Makaram (Saturn): 6.
      expect(rasiPorutham(4, 9).status, MatchStatus.bad);
      // Kanni (Mercury) → Mesham (Mars): 8.
      expect(rasiPorutham(5, 0).status, MatchStatus.bad);
    });
    test('6/8 with the same lord is the standard exception', () {
      // Mesham → Viruchigam: count 8, both Mars.
      final r = rasiPorutham(0, 7);
      expect(r.status, MatchStatus.medium);
      expect(r.reason, 'sixEightException');
    });
    test('beyond 6 (other than 8/12) is good, 3–5 medium', () {
      expect(rasiPorutham(0, 8).status, MatchStatus.good); // 9
      expect(rasiPorutham(0, 10).status, MatchStatus.good); // 11
      expect(rasiPorutham(0, 3).status, MatchStatus.medium); // 4
    });
  });

  group('Rasi Athipathi', () {
    test('same lord good', () {
      expect(rasiAthipathiPorutham(0, 7).status, MatchStatus.good);
    });
    test('mutual friends good', () {
      // Simmam (Sun) – Mesham (Mars)
      expect(rasiAthipathiPorutham(4, 0).status, MatchStatus.good);
    });
    test('enemy on either side bad', () {
      // Simmam (Sun) – Thulam (Venus)
      expect(rasiAthipathiPorutham(4, 6).status, MatchStatus.bad);
      // Kadagam (Moon) – Mithunam (Mercury): Mercury sees Moon as enemy.
      expect(rasiAthipathiPorutham(3, 2).status, MatchStatus.bad);
    });
    test('neutral medium', () {
      // Mesham (Mars) – Thulam (Venus): mutually neutral.
      expect(rasiAthipathiPorutham(0, 6).status, MatchStatus.medium);
    });
    test('relation table follows the specification', () {
      expect(relation(Planet.saturn, Planet.mars), Relation.enemy);
      expect(relation(Planet.moon, Planet.saturn), Relation.neutral);
      expect(relation(Planet.venus, Planet.saturn), Relation.friend);
    });
  });

  group('Vasiyam', () {
    test('vasiya rasi is good', () {
      expect(vasiyamPorutham(0, 4).status, MatchStatus.good); // Mesham→Simmam
      expect(vasiyamPorutham(4, 0).status, MatchStatus.good); // reverse
    });
    test('non-vasiya is bad', () {
      expect(vasiyamPorutham(0, 1).status, MatchStatus.bad);
    });
    test('every rasi has an entry', () {
      expect(PoruthamTables.vasiyam.keys.toSet(), {
        for (var i = 0; i < 12; i++) i,
      });
    });
  });

  group('Rajju', () {
    test('groups have 6,6,6,6,3 stars', () {
      int n(Rajju r) => PoruthamTables.rajju.where((e) => e == r).length;
      expect(n(Rajju.paadha), 6);
      expect(n(Rajju.thodai), 6);
      expect(n(Rajju.udhara), 6);
      expect(n(Rajju.kanta), 6);
      expect(n(Rajju.siro), 3);
    });
    test('same rajju is bad', () {
      expect(rajjuPorutham(ashwini, revathi).status, MatchStatus.bad);
      expect(rajjuPorutham(mrigasirisham, avittam).status, MatchStatus.bad);
    });
    test('different rajju is good', () {
      expect(rajjuPorutham(ashwini, bharani).status, MatchStatus.good);
    });
  });

  group('Vedhai', () {
    test('listed pairs are bad (mutual)', () {
      const pairs = [
        (ashwini, kettai),
        (bharani, anusham),
        (karthigai, visakam),
        (rohini, swathi),
        (thiruvathirai, thiruvonam),
        (punarpoosam, uthiradam),
        (poosam, pooradam),
        (ayilyam, moolam),
        (magam, revathi),
        (pooram, uthirattathi),
        (uthiram, poorattathi),
        (hastham, sathayam),
        (mrigasirisham, chithirai),
        (chithirai, avittam),
        (mrigasirisham, avittam),
      ];
      for (final (a, b) in pairs) {
        expect(vedhaiPorutham(a, b).status, MatchStatus.bad, reason: '$a-$b');
        expect(vedhaiPorutham(b, a).status, MatchStatus.bad, reason: '$b-$a');
      }
    });
    test('other pairs are fine', () {
      expect(vedhaiPorutham(ashwini, bharani).status, MatchStatus.good);
      expect(vedhaiPorutham(ashwini, ashwini).status, MatchStatus.good);
    });
  });

  group('full match', () {
    test('returns ten items and a score out of 10', () {
      final r = matchPorutham(
        bride: const PoruthamPartner(nakshatra: ashwini, rasi: 0),
        groom: const PoruthamPartner(nakshatra: uthiram, rasi: 4),
      );
      expect(r.items.length, 10);
      expect(r.items.map((e) => e.kind).toSet(), PoruthamKind.values.toSet());
      expect(r.score, inInclusiveRange(0, 10));
    });
    test('rajju mismatch is flagged', () {
      final r = matchPorutham(
        bride: const PoruthamPartner(nakshatra: ashwini, rasi: 0),
        groom: const PoruthamPartner(nakshatra: ayilyam, rasi: 3),
      );
      expect(r.rajjuMismatch, isTrue);
    });
  });
}
