import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/yogam.dart';

Map<String, dynamic> load(String lang, String file) =>
    jsonDecode(File('assets/content/$lang/$file').readAsStringSync())
        as Map<String, dynamic>;

/// Reason codes each porutham rule can emit (see core/astro/porutham.dart).
const poruthamReasons = {
  'dinam': {'goodCount', 'badCount'},
  'ganam': {'same', 'devaManushya', 'rakshasa'},
  'mahendram': {'goodCount', 'badCount'},
  'streeDeergham': {'good', 'medium', 'bad'},
  'yoni': {'same', 'enemy', 'neutral'},
  'rasi': {
    'best',
    'same',
    'good',
    'medium',
    'twoTwelve',
    'sixEight',
    'twoTwelveException',
    'sixEightException',
  },
  'rasiAthipathi': {'sameLord', 'friend', 'neutral', 'enemy'},
  'vasiyam': {'mutual', 'oneWay', 'none'},
  'rajju': {'same', 'different'},
  'vedhai': {'vedhai', 'none'},
};

/// Reason codes emitted by the yogam engine.
const yogamReasonCodes = {
  'fromLagna',
  'fromMoon',
  'fromVenus',
  'marsStrong',
  'jupiterAspect',
  'moonConjunct',
  'lagnaKadagamSimmam',
  'houseSignException',
  'rahuToKetu',
  'ketuToRahu',
  'exalted',
  'ownSign',
  'conjunction',
  'mutualAspect',
  'debilitationLordInKendra',
  'exaltationLordInKendra',
  'exaltedPlanetInKendra',
  'planetInKendra',
  'full',
  'partial',
  'harsha',
  'sarala',
  'vimala',
};

void main() {
  for (final lang in ['ta', 'en']) {
    group(lang, () {
      test('palan entry counts', () {
        expect((load(lang, 'lagna_palan.json')['entries'] as List).length, 12);
        expect((load(lang, 'rasi_palan.json')['entries'] as List).length, 12);
        final nak = load(lang, 'nakshatra_palan.json')['entries'] as List;
        expect(nak.length, 27);
        for (final e in nak) {
          expect(((e as Map)['padam'] as List).length, 4);
          expect(e['reviewed'], isFalse);
        }
      });

      test('every yogam rule has content and every reason a label', () {
        final y = load(lang, 'yogam.json');
        final items = y['items'] as Map<String, dynamic>;
        for (final rule in yogamRules) {
          expect(items.keys, contains(rule.id));
        }
        expect(
          (y['reasons'] as Map).keys.toSet(),
          containsAll(yogamReasonCodes),
        );
      });

      test('every porutham reason has an explanation', () {
        final p = load(lang, 'porutham_explanations.json');
        final kinds = p['kinds'] as Map<String, dynamic>;
        for (final k in PoruthamKind.values) {
          final reasons = (kinds[k.name] as Map)['reasons'] as Map;
          expect(
            reasons.keys.toSet(),
            containsAll(poruthamReasons[k.name]!),
            reason: k.name,
          );
        }
        final terms = p['terms'] as Map<String, dynamic>;
        expect((terms['yoni'] as Map).length, 14);
        expect((terms['rajju'] as Map).length, 5);
        expect((terms['gana'] as Map).length, 3);
      });

      test('planet-in-house covers 9 × 12', () {
        final planets =
            load(lang, 'planet_in_house.json')['planets']
                as Map<String, dynamic>;
        for (final p in Planet.values) {
          expect(
            ((planets[p.name] as Map)['houses'] as List).length,
            12,
            reason: p.name,
          );
        }
      });
    });
  }

  test('ARB files define the same keys', () {
    Set<String> keys(String f) =>
        (jsonDecode(File('lib/l10n/$f').readAsStringSync()) as Map).keys
            .cast<String>()
            .where((k) => !k.startsWith('@'))
            .toSet();
    expect(keys('app_ta.arb'), keys('app_en.arb'));
  });
}
