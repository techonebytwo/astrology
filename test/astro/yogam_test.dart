import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/yogam_result.dart';
import 'package:jathagam/core/astro/yogam.dart';

/// A neutral base placement; tests override what they need.
/// Lagnam Mesham (0). Planets spread so that few yogams fire.
Map<Planet, int> base() => {
  Planet.sun: 0,
  Planet.moon: 2,
  Planet.mars: 10,
  Planet.mercury: 1,
  Planet.jupiter: 11,
  Planet.venus: 11,
  Planet.saturn: 4,
  Planet.rahu: 8,
};

Set<String> ids(ChartFacts f) => evaluateYogams(f).map((e) => e.id).toSet();

YogamResult? find(ChartFacts f, String id) {
  for (final r in evaluateYogams(f)) {
    if (r.id == id) return r;
  }
  return null;
}

ChartFacts facts(Map<Planet, int> overrides, {int lagna = 0}) =>
    ChartFacts.fromRasis(lagna, {...base(), ...overrides});

void main() {
  test('Gajakesari: Jupiter in kendra from Moon', () {
    expect(
      ids(facts({Planet.moon: 2, Planet.jupiter: 5})),
      contains('gajakesari'),
    );
    expect(
      ids(facts({Planet.moon: 2, Planet.jupiter: 3})),
      isNot(contains('gajakesari')),
    );
  });

  test('Budhaditya: Sun with Mercury', () {
    expect(
      ids(facts({Planet.sun: 3, Planet.mercury: 3})),
      contains('budhaditya'),
    );
    expect(
      ids(facts({Planet.sun: 3, Planet.mercury: 4})),
      isNot(contains('budhaditya')),
    );
  });

  test('Chandra-Mangala: conjunction or mutual 7th', () {
    expect(
      ids(facts({Planet.moon: 6, Planet.mars: 6})),
      contains('chandraMangala'),
    );
    expect(
      ids(facts({Planet.moon: 6, Planet.mars: 0})),
      contains('chandraMangala'),
    );
    expect(
      ids(facts({Planet.moon: 6, Planet.mars: 8})),
      isNot(contains('chandraMangala')),
    );
  });

  group('Pancha Mahapurusha', () {
    test('Ruchaka: Mars exalted in kendra', () {
      // Lagnam Thulam (6): Magaram is the 4th.
      expect(ids(facts({Planet.mars: 9}, lagna: 6)), contains('ruchaka'));
      expect(ids(facts({Planet.mars: 9})), contains('ruchaka')); // 10th
      expect(
        ids(facts({Planet.mars: 9}, lagna: 1)),
        isNot(contains('ruchaka')),
      );
    });
    test('Bhadra: Mercury own/exalted in kendra', () {
      expect(
        ids(facts({Planet.mercury: 2, Planet.sun: 2}, lagna: 2)),
        contains('bhadra'),
      );
    });
    test('Hamsa: Jupiter in Kadagam from Mesham lagna', () {
      expect(ids(facts({Planet.jupiter: 3})), contains('hamsa'));
    });
    test('Malavya: Venus in Thulam 7th', () {
      expect(ids(facts({Planet.venus: 6})), contains('malavya'));
    });
    test('Sasa: Saturn in Magaram 10th', () {
      expect(ids(facts({Planet.saturn: 9})), contains('sasa'));
      expect(ids(facts({Planet.saturn: 8})), isNot(contains('sasa')));
    });
  });

  test('Neecha Bhanga: debilitated Jupiter with Saturn (lord) in kendra', () {
    // Jupiter debilitated in Magaram (9). Lord Saturn in Mesham (lagna kendra).
    final f = facts({Planet.jupiter: 9, Planet.saturn: 0});
    final r = find(f, 'neechaBhanga');
    expect(r, isNotNull);
    expect(r!.planets, contains(Planet.jupiter));
    expect(r.reasons, contains('debilitationLordInKendra'));
  });

  test('Neecha without cancellation does not fire', () {
    // Sun debilitated in Thulam (6). Venus (lord) in 2nd from lagna & moon
    // arranged away from kendras; Saturn (exalted in Thulam) away too;
    // Mars (lord of exaltation sign Mesham) away.
    final f = ChartFacts.fromRasis(0, {
      Planet.sun: 6,
      Planet.moon: 0,
      Planet.mars: 1,
      Planet.mercury: 7,
      Planet.jupiter: 2,
      Planet.venus: 5,
      Planet.saturn: 4,
      Planet.rahu: 8,
    });
    expect(ids(f), isNot(contains('neechaBhanga')));
  });

  group('Kemadruma', () {
    test('Moon isolated → dosham', () {
      final f = ChartFacts.fromRasis(0, {
        Planet.moon: 0,
        Planet.sun: 1,
        Planet.mars: 5,
        Planet.mercury: 4,
        Planet.jupiter: 5,
        Planet.venus: 2,
        Planet.saturn: 8,
        Planet.rahu: 4,
      });
      // Venus is 3rd: nothing in 2nd/12th from Moon except the Sun.
      final r = find(f, 'kemadruma');
      expect(r, isNotNull);
      expect(r!.kind, YogamKind.dosham);
      expect(r.cancelled, isFalse);
    });
    test('cancelled by a planet in kendra', () {
      final f = ChartFacts.fromRasis(0, {
        Planet.moon: 0,
        Planet.sun: 1,
        Planet.mars: 3,
        Planet.mercury: 4,
        Planet.jupiter: 5,
        Planet.venus: 2,
        Planet.saturn: 8,
        Planet.rahu: 4,
      });
      expect(find(f, 'kemadruma')!.cancelled, isTrue);
    });
    test('absent when a planet is 2nd from Moon', () {
      expect(
        ids(facts({Planet.moon: 2, Planet.mercury: 3})),
        isNot(contains('kemadruma')),
      );
    });
  });

  test('Adhi: benefics in 6/7/8 from Moon', () {
    final f = facts({
      Planet.moon: 0,
      Planet.mercury: 5,
      Planet.jupiter: 6,
      Planet.venus: 7,
    });
    final r = find(f, 'adhi');
    expect(r, isNotNull);
    expect(r!.reasons, ['full']);
    expect(
      ids(facts({Planet.moon: 0, Planet.mercury: 1})),
      isNot(contains('adhi')),
    );
  });

  group('Sunapha / Anapha / Durudhura', () {
    Map<Planet, int> lonely() => {
      Planet.moon: 0,
      Planet.sun: 0,
      Planet.mars: 4,
      Planet.mercury: 4,
      Planet.jupiter: 5,
      Planet.venus: 6,
      Planet.saturn: 8,
      Planet.rahu: 3,
    };
    test('Sunapha only 2nd occupied', () {
      final f = ChartFacts.fromRasis(0, {...lonely(), Planet.mars: 1});
      expect(ids(f), containsAll(['sunapha']));
      expect(ids(f), isNot(contains('anapha')));
      expect(ids(f), isNot(contains('durudhura')));
    });
    test('Anapha only 12th occupied', () {
      final f = ChartFacts.fromRasis(0, {...lonely(), Planet.mars: 11});
      expect(ids(f), contains('anapha'));
      expect(ids(f), isNot(contains('sunapha')));
    });
    test('Durudhura both sides', () {
      final f = ChartFacts.fromRasis(0, {
        ...lonely(),
        Planet.mars: 11,
        Planet.saturn: 1,
      });
      expect(ids(f), contains('durudhura'));
      expect(ids(f), isNot(contains('sunapha')));
      expect(ids(f), isNot(contains('anapha')));
    });
    test('Sun does not count', () {
      final f = ChartFacts.fromRasis(0, {...lonely(), Planet.sun: 1});
      expect(ids(f), isNot(contains('sunapha')));
    });
  });

  test('Vipareetha Raja: 6th lord in 8th', () {
    // Mesham lagna: 6th Kanni lord Mercury placed in 8th (Viruchigam).
    final r = find(facts({Planet.mercury: 7}), 'vipareethaRaja');
    expect(r, isNotNull);
    expect(r!.reasons, contains('harsha'));
  });

  group('Sevvai Dosham', () {
    test('Mars in 7th from lagna', () {
      final f = ChartFacts.fromRasis(0, {
        ...base(),
        Planet.mars: 6,
        Planet.jupiter: 1,
        Planet.moon: 1,
        Planet.venus: 1,
      });
      final r = evaluateSevvaiDosham(f)!;
      expect(r.reasons, contains('fromLagna'));
      expect(r.cancelled, isFalse);
    });
    test('own sign exception (Mars in Viruchigam, 8th)', () {
      final f = ChartFacts.fromRasis(0, {
        ...base(),
        Planet.mars: 7,
        Planet.jupiter: 1,
      });
      final r = evaluateSevvaiDosham(f)!;
      expect(r.cancelled, isTrue);
      expect(r.reasons, contains('marsStrong'));
    });
    test('Jupiter aspect exception', () {
      // Mars in 7th (Thulam); Jupiter in Kumbam aspects 9th = Thulam.
      final f = ChartFacts.fromRasis(0, {
        ...base(),
        Planet.mars: 6,
        Planet.jupiter: 10,
      });
      expect(evaluateSevvaiDosham(f)!.reasons, contains('jupiterAspect'));
    });
    test('Kadagam / Simmam lagna exception', () {
      final f = ChartFacts.fromRasis(4, {
        ...base(),
        Planet.mars: 10,
        Planet.jupiter: 1,
      });
      expect(evaluateSevvaiDosham(f)!.reasons, contains('lagnaKadagamSimmam'));
    });
    test('no dosham when Mars is in 3rd from all references', () {
      final f = ChartFacts.fromRasis(0, {
        ...base(),
        Planet.mars: 2,
        Planet.moon: 0,
        Planet.venus: 0,
      });
      expect(evaluateSevvaiDosham(f), isNull);
    });
  });

  group('Kala Sarpa', () {
    test('all planets between Rahu and Ketu', () {
      final f = ChartFacts.fromRasis(0, {
        Planet.rahu: 0,
        Planet.sun: 1,
        Planet.moon: 2,
        Planet.mars: 3,
        Planet.mercury: 1,
        Planet.jupiter: 4,
        Planet.venus: 2,
        Planet.saturn: 5,
      });
      expect(evaluateKalaSarpa(f)!.reasons, ['rahuToKetu']);
    });
    test('on the other side', () {
      final f = ChartFacts.fromRasis(0, {
        Planet.rahu: 6,
        Planet.sun: 1,
        Planet.moon: 2,
        Planet.mars: 3,
        Planet.mercury: 1,
        Planet.jupiter: 4,
        Planet.venus: 2,
        Planet.saturn: 5,
      });
      expect(evaluateKalaSarpa(f)!.reasons, ['ketuToRahu']);
    });
    test('broken axis → none', () {
      final f = ChartFacts.fromRasis(0, {...base(), Planet.rahu: 0});
      expect(evaluateKalaSarpa(f), isNull);
    });
  });
}
