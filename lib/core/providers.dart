import 'dart:async';

import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/astro_engine.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/bootstrap.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/data/city_database.dart';
import 'package:jathagam/core/data/city_repository.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/data/profile_database.dart';
import 'package:jathagam/core/data/profile_repository.dart';
import 'package:jathagam/core/data/settings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'providers.g.dart';

/// Overridden in `main()` with the instance loaded before `runApp`.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('sharedPreferences must be overridden');

/// Overridden in `main()` once files are prepared.
@Riverpod(keepAlive: true)
AppPaths appPaths(Ref ref) =>
    throw UnimplementedError('appPaths must be overridden');

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    SettingsRepository(ref.watch(sharedPreferencesProvider));

/// Current user preferences.
@Riverpod(keepAlive: true)
class Settings extends _$Settings {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> update(AppSettings Function(AppSettings s) change) async {
    state = change(state);
    await ref.read(settingsRepositoryProvider).save(state);
  }
}

@Riverpod(keepAlive: true)
AstroEngine astroEngine(Ref ref) =>
    AstroEngine(epheDir: ref.watch(appPathsProvider).epheDir);

@Riverpod(keepAlive: true)
ProfileDatabase profileDatabase(Ref ref) {
  final db = ProfileDatabase(driftDatabase(name: 'profiles'));
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
CityDatabase cityDatabase(Ref ref) {
  final file = ref.watch(appPathsProvider).cityDbFile;
  final db = CityDatabase(NativeDatabase.createInBackground(file));
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) =>
    ProfileRepository(ref.watch(profileDatabaseProvider));

@Riverpod(keepAlive: true)
CityRepository cityRepository(Ref ref) =>
    CityRepository(ref.watch(cityDatabaseProvider));

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) => ContentRepository(rootBundle);

/// All saved profiles, most recently updated first.
@riverpod
Stream<List<Profile>> profiles(Ref ref) =>
    ref.watch(profileRepositoryProvider).watchAll();

@riverpod
Stream<Profile?> profile(Ref ref, int id) =>
    ref.watch(profileRepositoryProvider).watch(id);

/// Computes a chart in a background isolate.
@riverpod
Future<JathagamChart> chart(Ref ref, BirthData birth) {
  final astro = ref.watch(settingsProvider.select((s) => s.astro));
  return ref.watch(astroEngineProvider).chart(birth, astro);
}

/// Panchangam at the moment of birth.
@riverpod
Future<MomentPanchang> birthPanchang(Ref ref, BirthData birth) {
  final astro = ref.watch(settingsProvider.select((s) => s.astro));
  return ref.watch(astroEngineProvider).birthPanchang(birth, astro);
}

/// Content for the current language.
@riverpod
Future<AstroContent> content(Ref ref) {
  final lang = ref.watch(settingsProvider.select((s) => s.languageCode));
  return ref.watch(contentRepositoryProvider).load(lang);
}

/// Ticks every 30 seconds (drives countdowns and day roll-over).
@riverpod
Stream<DateTime> clock(Ref ref) async* {
  yield DateTime.now();
  yield* Stream.periodic(const Duration(seconds: 30), (_) => DateTime.now());
}

/// Local civil date at the Panchangam city; changes at local midnight.
@riverpod
DateTime panchangamDate(Ref ref) {
  final place = ref.watch(settingsProvider.select((s) => s.defaultPlace));
  final now = ref.watch(clockProvider).value ?? DateTime.now();
  final wall = toZoneWallClock(place.timeZone, now.toUtc());
  return DateTime.utc(wall.year, wall.month, wall.day);
}

/// Today's Panchangam at the chosen city.
@riverpod
Future<Panchangam> todayPanchangam(Ref ref) {
  final place = ref.watch(settingsProvider.select((s) => s.defaultPlace));
  final astro = ref.watch(settingsProvider.select((s) => s.astro));
  final date = ref.watch(panchangamDateProvider);
  return ref
      .watch(astroEngineProvider)
      .panchangam(
        localDate: date,
        zone: place.timeZone,
        latitude: place.latitude,
        longitude: place.longitude,
        settings: astro,
      );
}
