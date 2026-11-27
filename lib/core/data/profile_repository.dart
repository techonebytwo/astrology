import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/data/profile_database.dart';

/// Chart highlights cached alongside a profile.
typedef ProfileHighlights = ({int moonRasi, int moonNakshatra, int lagnaRasi});

/// Local CRUD for profiles plus JSON backup / restore.
class ProfileRepository {
  ProfileRepository(this._db);

  final ProfileDatabase _db;

  static const backupFormat = 'jathagam-backup';
  static const backupVersion = 1;

  Profile _map(ProfileRow r) => Profile(
    id: r.id,
    birth: BirthData(
      name: r.name,
      gender: Gender.values.byName(r.gender),
      year: r.year,
      month: r.month,
      day: r.day,
      hour: r.hour,
      minute: r.minute,
      second: r.second,
      timeUnknown: r.timeUnknown,
      placeName: r.placeName,
      latitude: r.latitude,
      longitude: r.longitude,
      timeZone: r.timeZone,
    ),
    moonRasi: r.moonRasi,
    moonNakshatra: r.moonNakshatra,
    lagnaRasi: r.lagnaRasi,
    createdAt: r.createdAt,
    updatedAt: r.updatedAt,
  );

  ProfilesCompanion _companion(
    BirthData b,
    ProfileHighlights? h, {
    DateTime? createdAt,
  }) {
    final now = DateTime.now();
    return ProfilesCompanion(
      name: Value(b.name.trim()),
      gender: Value(b.gender.name),
      year: Value(b.year),
      month: Value(b.month),
      day: Value(b.day),
      hour: Value(b.hour),
      minute: Value(b.minute),
      second: Value(b.second),
      timeUnknown: Value(b.timeUnknown),
      placeName: Value(b.placeName),
      latitude: Value(b.latitude),
      longitude: Value(b.longitude),
      timeZone: Value(b.timeZone),
      moonRasi: Value(h?.moonRasi),
      moonNakshatra: Value(h?.moonNakshatra),
      lagnaRasi: Value(h?.lagnaRasi),
      createdAt: createdAt == null ? const Value.absent() : Value(createdAt),
      updatedAt: Value(now),
    );
  }

  Stream<List<Profile>> watchAll() =>
      (_db.select(_db.profiles)
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch()
          .map((rows) => rows.map(_map).toList());

  Future<List<Profile>> all() async =>
      (await _db.select(_db.profiles).get()).map(_map).toList();

  Future<Profile?> byId(int id) async {
    final row = await (_db.select(
      _db.profiles,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _map(row);
  }

  Stream<Profile?> watch(int id) =>
      (_db.select(_db.profiles)..where((t) => t.id.equals(id)))
          .watchSingleOrNull()
          .map((r) => r == null ? null : _map(r));

  Future<int> create(BirthData b, [ProfileHighlights? h]) => _db
      .into(_db.profiles)
      .insert(_companion(b, h, createdAt: DateTime.now()));

  Future<void> update(int id, BirthData b, [ProfileHighlights? h]) async {
    await (_db.update(
      _db.profiles,
    )..where((t) => t.id.equals(id))).write(_companion(b, h));
  }

  Future<void> delete(int id) async {
    await (_db.delete(_db.profiles)..where((t) => t.id.equals(id))).go();
  }

  /// Serialises every profile into a portable JSON document.
  Future<String> exportJson() async {
    final list = await all();
    return const JsonEncoder.withIndent('  ').convert({
      'format': backupFormat,
      'version': backupVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'profiles': [for (final p in list) p.birth.toJson()],
    });
  }

  /// Imports profiles from [json]; skips exact duplicates. Returns the number
  /// of profiles added. Throws [FormatException] for invalid files.
  Future<int> importJson(String json) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(json);
    } on FormatException {
      rethrow;
    }
    if (decoded is! Map<String, dynamic> ||
        decoded['format'] != backupFormat ||
        decoded['profiles'] is! List) {
      throw const FormatException('Not a Jathagam backup file');
    }
    final incoming = [
      for (final e in decoded['profiles'] as List)
        BirthData.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
    final existing = (await all()).map((p) => p.birth).toSet();
    var added = 0;
    await _db.transaction(() async {
      for (final b in incoming) {
        if (existing.contains(b)) continue;
        await create(b);
        added++;
      }
    });
    return added;
  }
}
