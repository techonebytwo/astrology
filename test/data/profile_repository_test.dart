import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/data/profile_database.dart';
import 'package:jathagam/core/data/profile_repository.dart';

const sample = BirthData(
  name: 'Test Person',
  gender: Gender.female,
  year: 1990,
  month: 5,
  day: 17,
  hour: 9,
  minute: 45,
  placeName: 'Madurai, Tamil Nadu, IN',
  latitude: 9.9252,
  longitude: 78.1198,
  timeZone: 'Asia/Kolkata',
);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late ProfileDatabase db;
  late ProfileRepository repo;

  setUp(() {
    db = ProfileDatabase(NativeDatabase.memory());
    repo = ProfileRepository(db);
  });

  tearDown(() => db.close());

  test('create, read, update, delete', () async {
    final id = await repo.create(sample, (
      moonRasi: 1,
      moonNakshatra: 3,
      lagnaRasi: 2,
    ));
    final p = await repo.byId(id);
    expect(p!.birth, sample);
    expect(p.moonNakshatra, 3);

    await repo.update(id, sample.copyWith(name: 'Renamed'));
    expect((await repo.byId(id))!.birth.name, 'Renamed');

    await repo.delete(id);
    expect(await repo.byId(id), isNull);
  });

  test('watchAll emits saved profiles', () async {
    await repo.create(sample);
    final list = await repo.watchAll().first;
    expect(list, hasLength(1));
  });

  test('backup round-trip skips duplicates', () async {
    await repo.create(sample);
    await repo.create(sample.copyWith(name: 'Second', gender: Gender.male));
    final json = await repo.exportJson();

    final other = ProfileRepository(ProfileDatabase(NativeDatabase.memory()));
    expect(await other.importJson(json), 2);
    expect(await other.importJson(json), 0);
    expect(
      (await other.all()).map((e) => e.birth.name),
      containsAll(['Test Person', 'Second']),
    );
  });

  test('invalid backup throws FormatException', () async {
    expect(() => repo.importJson('{"hello": 1}'), throwsFormatException);
    expect(() => repo.importJson('not json'), throwsFormatException);
  });
}
