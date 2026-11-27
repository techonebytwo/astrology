import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/data/city_database.dart';
import 'package:jathagam/core/data/city_repository.dart';

void main() {
  late CityDatabase db;
  late CityRepository repo;

  setUpAll(() async {
    db = CityDatabase(NativeDatabase(File('assets/cities/cities.db')));
    repo = CityRepository(db);
    await repo.warmUp();
  });

  tearDownAll(() => db.close());

  test('prefix search ranks Indian cities first, then population', () async {
    final r = await repo.search('chen');
    expect(r.first.name, 'Chennai');
    expect(r.first.timeZone, 'Asia/Kolkata');
    expect(r.first.admin1, 'Tamil Nadu');
  });

  test('alternate names find the city (Madras → Chennai)', () async {
    final r = await repo.search('madras');
    expect(r.map((e) => e.name), contains('Chennai'));
  });

  test('Tamil script search', () async {
    final r = await repo.search('மதுரை');
    expect(r.first.name, 'Madurai');
  });

  test('fuzzy match tolerates a typo', () async {
    final r = await repo.search('coimbatre');
    expect(r.map((e) => e.name), contains('Coimbatore'));
  });

  test('foreign cities resolve to their IANA zone', () async {
    final r = await repo.search('london');
    expect(r.first.country, 'GB');
    expect(r.first.timeZone, 'Europe/London');
  });

  test('answers within 50 ms after warm-up', () async {
    final sw = Stopwatch()..start();
    for (final q in ['ma', 'tiru', 'kanchi', 'new y', 'sydn']) {
      await repo.search(q);
    }
    sw.stop();
    expect(sw.elapsedMilliseconds / 5, lessThan(50));
  });

  test('empty query returns nothing', () async {
    expect(await repo.search('  '), isEmpty);
  });

  test('fold strips accents', () {
    expect(foldPlaceName('Thanjāvūr'), 'thanjavur');
    expect(foldPlaceName('  São   Paulo '), 'sao paulo');
  });
}
