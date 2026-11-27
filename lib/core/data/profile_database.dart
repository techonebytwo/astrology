import 'package:drift/drift.dart';

part 'profile_database.g.dart';

/// Saved birth profiles. Everything is stored locally only.
@DataClassName('ProfileRow')
class Profiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();

  /// `male` / `female` / `other` (the `Gender` enum name).
  TextColumn get gender => text()();
  IntColumn get year => integer()();
  IntColumn get month => integer()();
  IntColumn get day => integer()();
  IntColumn get hour => integer()();
  IntColumn get minute => integer()();
  IntColumn get second => integer().withDefault(const Constant(0))();
  BoolColumn get timeUnknown => boolean().withDefault(const Constant(false))();
  TextColumn get placeName => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get timeZone => text()();

  /// Cached Moon rasi / nakshatra for list chips (recomputed on save).
  IntColumn get moonRasi => integer().nullable()();
  IntColumn get moonNakshatra => integer().nullable()();
  IntColumn get lagnaRasi => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DriftDatabase(tables: [Profiles])
class ProfileDatabase extends _$ProfileDatabase {
  ProfileDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
