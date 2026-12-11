// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridden in `main()` with the instance loaded before `runApp`.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Overridden in `main()` with the instance loaded before `runApp`.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Overridden in `main()` with the instance loaded before `runApp`.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'0f96a90375e41f553bea163ff697d27de0e08a6b';

/// Overridden in `main()` once files are prepared.

@ProviderFor(appPaths)
final appPathsProvider = AppPathsProvider._();

/// Overridden in `main()` once files are prepared.

final class AppPathsProvider
    extends $FunctionalProvider<AppPaths, AppPaths, AppPaths>
    with $Provider<AppPaths> {
  /// Overridden in `main()` once files are prepared.
  AppPathsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appPathsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appPathsHash();

  @$internal
  @override
  $ProviderElement<AppPaths> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppPaths create(Ref ref) {
    return appPaths(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPaths value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppPaths>(value),
    );
  }
}

String _$appPathsHash() => r'9709231966bd6a31887219210b7a25f3eec4dd23';

@ProviderFor(settingsRepository)
final settingsRepositoryProvider = SettingsRepositoryProvider._();

final class SettingsRepositoryProvider
    extends
        $FunctionalProvider<
          SettingsRepository,
          SettingsRepository,
          SettingsRepository
        >
    with $Provider<SettingsRepository> {
  SettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsRepository create(Ref ref) {
    return settingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsRepository>(value),
    );
  }
}

String _$settingsRepositoryHash() =>
    r'cb57457244062d3bd9be73a1a3ee43a55e76dd3d';

/// Current user preferences.

@ProviderFor(Settings)
final settingsProvider = SettingsProvider._();

/// Current user preferences.
final class SettingsProvider extends $NotifierProvider<Settings, AppSettings> {
  /// Current user preferences.
  SettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsHash();

  @$internal
  @override
  Settings create() => Settings();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppSettings>(value),
    );
  }
}

String _$settingsHash() => r'4831b42fc488ae370483d83aa1c6891f055a892c';

/// Current user preferences.

abstract class _$Settings extends $Notifier<AppSettings> {
  AppSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppSettings, AppSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppSettings, AppSettings>,
              AppSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(astroEngine)
final astroEngineProvider = AstroEngineProvider._();

final class AstroEngineProvider
    extends $FunctionalProvider<AstroEngine, AstroEngine, AstroEngine>
    with $Provider<AstroEngine> {
  AstroEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'astroEngineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$astroEngineHash();

  @$internal
  @override
  $ProviderElement<AstroEngine> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AstroEngine create(Ref ref) {
    return astroEngine(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AstroEngine value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AstroEngine>(value),
    );
  }
}

String _$astroEngineHash() => r'fc369ce6134f118ad01c3eb7b773633d71bd17ed';

@ProviderFor(profileDatabase)
final profileDatabaseProvider = ProfileDatabaseProvider._();

final class ProfileDatabaseProvider
    extends
        $FunctionalProvider<ProfileDatabase, ProfileDatabase, ProfileDatabase>
    with $Provider<ProfileDatabase> {
  ProfileDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileDatabaseHash();

  @$internal
  @override
  $ProviderElement<ProfileDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ProfileDatabase create(Ref ref) {
    return profileDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileDatabase>(value),
    );
  }
}

String _$profileDatabaseHash() => r'ee88940eb06edce72ff2208d96e58056a890d823';

@ProviderFor(cityDatabase)
final cityDatabaseProvider = CityDatabaseProvider._();

final class CityDatabaseProvider
    extends $FunctionalProvider<CityDatabase, CityDatabase, CityDatabase>
    with $Provider<CityDatabase> {
  CityDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cityDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cityDatabaseHash();

  @$internal
  @override
  $ProviderElement<CityDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CityDatabase create(Ref ref) {
    return cityDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CityDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CityDatabase>(value),
    );
  }
}

String _$cityDatabaseHash() => r'1c9655ed73c469f5b7fd83b4eef0b7c5b5cc55ce';

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

final class ProfileRepositoryProvider
    extends
        $FunctionalProvider<
          ProfileRepository,
          ProfileRepository,
          ProfileRepository
        >
    with $Provider<ProfileRepository> {
  ProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileRepository create(Ref ref) {
    return profileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRepository>(value),
    );
  }
}

String _$profileRepositoryHash() => r'd30f6d700afcfc1bfa9d2139482006531bc86eff';

@ProviderFor(cityRepository)
final cityRepositoryProvider = CityRepositoryProvider._();

final class CityRepositoryProvider
    extends $FunctionalProvider<CityRepository, CityRepository, CityRepository>
    with $Provider<CityRepository> {
  CityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cityRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cityRepositoryHash();

  @$internal
  @override
  $ProviderElement<CityRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CityRepository create(Ref ref) {
    return cityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CityRepository>(value),
    );
  }
}

String _$cityRepositoryHash() => r'38d5f7a830d27580b5963cb39a2a7734828960db';

@ProviderFor(contentRepository)
final contentRepositoryProvider = ContentRepositoryProvider._();

final class ContentRepositoryProvider
    extends
        $FunctionalProvider<
          ContentRepository,
          ContentRepository,
          ContentRepository
        >
    with $Provider<ContentRepository> {
  ContentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentRepositoryHash();

  @$internal
  @override
  $ProviderElement<ContentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContentRepository create(Ref ref) {
    return contentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContentRepository>(value),
    );
  }
}

String _$contentRepositoryHash() => r'35a72c34cb75b9f3b12e6ba6d35c55c7a72854da';

/// All saved profiles, most recently updated first.

@ProviderFor(profiles)
final profilesProvider = ProfilesProvider._();

/// All saved profiles, most recently updated first.

final class ProfilesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Profile>>,
          List<Profile>,
          Stream<List<Profile>>
        >
    with $FutureModifier<List<Profile>>, $StreamProvider<List<Profile>> {
  /// All saved profiles, most recently updated first.
  ProfilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profilesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profilesHash();

  @$internal
  @override
  $StreamProviderElement<List<Profile>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Profile>> create(Ref ref) {
    return profiles(ref);
  }
}

String _$profilesHash() => r'97d78b56057bd78c6b2f716b564ea14cf5a46a37';

@ProviderFor(profile)
final profileProvider = ProfileFamily._();

final class ProfileProvider
    extends
        $FunctionalProvider<AsyncValue<Profile?>, Profile?, Stream<Profile?>>
    with $FutureModifier<Profile?>, $StreamProvider<Profile?> {
  ProfileProvider._({
    required ProfileFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'profileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$profileHash();

  @override
  String toString() {
    return r'profileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Profile?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Profile?> create(Ref ref) {
    final argument = this.argument as int;
    return profile(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProfileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$profileHash() => r'f5c5b7272db4fea6b055fa49c2441764b6db17de';

final class ProfileFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Profile?>, int> {
  ProfileFamily._()
    : super(
        retry: null,
        name: r'profileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProfileProvider call(int id) => ProfileProvider._(argument: id, from: this);

  @override
  String toString() => r'profileProvider';
}

/// Computes a chart in a background isolate.

@ProviderFor(chart)
final chartProvider = ChartFamily._();

/// Computes a chart in a background isolate.

final class ChartProvider
    extends
        $FunctionalProvider<
          AsyncValue<JathagamChart>,
          JathagamChart,
          FutureOr<JathagamChart>
        >
    with $FutureModifier<JathagamChart>, $FutureProvider<JathagamChart> {
  /// Computes a chart in a background isolate.
  ChartProvider._({
    required ChartFamily super.from,
    required BirthData super.argument,
  }) : super(
         retry: null,
         name: r'chartProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chartHash();

  @override
  String toString() {
    return r'chartProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<JathagamChart> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<JathagamChart> create(Ref ref) {
    final argument = this.argument as BirthData;
    return chart(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChartProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chartHash() => r'4babb437fa1eebbe625cde5f63874c8188b9f578';

/// Computes a chart in a background isolate.

final class ChartFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<JathagamChart>, BirthData> {
  ChartFamily._()
    : super(
        retry: null,
        name: r'chartProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Computes a chart in a background isolate.

  ChartProvider call(BirthData birth) =>
      ChartProvider._(argument: birth, from: this);

  @override
  String toString() => r'chartProvider';
}

/// Panchangam at the moment of birth.

@ProviderFor(birthPanchang)
final birthPanchangProvider = BirthPanchangFamily._();

/// Panchangam at the moment of birth.

final class BirthPanchangProvider
    extends
        $FunctionalProvider<
          AsyncValue<MomentPanchang>,
          MomentPanchang,
          FutureOr<MomentPanchang>
        >
    with $FutureModifier<MomentPanchang>, $FutureProvider<MomentPanchang> {
  /// Panchangam at the moment of birth.
  BirthPanchangProvider._({
    required BirthPanchangFamily super.from,
    required BirthData super.argument,
  }) : super(
         retry: null,
         name: r'birthPanchangProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$birthPanchangHash();

  @override
  String toString() {
    return r'birthPanchangProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MomentPanchang> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MomentPanchang> create(Ref ref) {
    final argument = this.argument as BirthData;
    return birthPanchang(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BirthPanchangProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$birthPanchangHash() => r'ceb3dab0c7abf2974a2cc4f2f09c1cde9bf1cac8';

/// Panchangam at the moment of birth.

final class BirthPanchangFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MomentPanchang>, BirthData> {
  BirthPanchangFamily._()
    : super(
        retry: null,
        name: r'birthPanchangProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Panchangam at the moment of birth.

  BirthPanchangProvider call(BirthData birth) =>
      BirthPanchangProvider._(argument: birth, from: this);

  @override
  String toString() => r'birthPanchangProvider';
}

/// Content for the current language.

@ProviderFor(content)
final contentProvider = ContentProvider._();

/// Content for the current language.

final class ContentProvider
    extends
        $FunctionalProvider<
          AsyncValue<AstroContent>,
          AstroContent,
          FutureOr<AstroContent>
        >
    with $FutureModifier<AstroContent>, $FutureProvider<AstroContent> {
  /// Content for the current language.
  ContentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentHash();

  @$internal
  @override
  $FutureProviderElement<AstroContent> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AstroContent> create(Ref ref) {
    return content(ref);
  }
}

String _$contentHash() => r'4dc3e59c8c6ddb80ce66c8ab5cef8b55f6460b5e';

/// Ticks every 30 seconds (drives countdowns and day roll-over).

@ProviderFor(clock)
final clockProvider = ClockProvider._();

/// Ticks every 30 seconds (drives countdowns and day roll-over).

final class ClockProvider
    extends
        $FunctionalProvider<AsyncValue<DateTime>, DateTime, Stream<DateTime>>
    with $FutureModifier<DateTime>, $StreamProvider<DateTime> {
  /// Ticks every 30 seconds (drives countdowns and day roll-over).
  ClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockHash();

  @$internal
  @override
  $StreamProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DateTime> create(Ref ref) {
    return clock(ref);
  }
}

String _$clockHash() => r'4adb4c9e05c57e2c2249f43407aa3223854a8594';

/// Local civil date at the Panchangam city; changes at local midnight.

@ProviderFor(panchangamDate)
final panchangamDateProvider = PanchangamDateProvider._();

/// Local civil date at the Panchangam city; changes at local midnight.

final class PanchangamDateProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// Local civil date at the Panchangam city; changes at local midnight.
  PanchangamDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'panchangamDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$panchangamDateHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return panchangamDate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$panchangamDateHash() => r'5550e252127c57e71f579ad9b84e081605e5296a';

/// Today's Panchangam at the chosen city.

@ProviderFor(todayPanchangam)
final todayPanchangamProvider = TodayPanchangamProvider._();

/// Today's Panchangam at the chosen city.

final class TodayPanchangamProvider
    extends
        $FunctionalProvider<
          AsyncValue<Panchangam>,
          Panchangam,
          FutureOr<Panchangam>
        >
    with $FutureModifier<Panchangam>, $FutureProvider<Panchangam> {
  /// Today's Panchangam at the chosen city.
  TodayPanchangamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayPanchangamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayPanchangamHash();

  @$internal
  @override
  $FutureProviderElement<Panchangam> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Panchangam> create(Ref ref) {
    return todayPanchangam(ref);
  }
}

String _$todayPanchangamHash() => r'2d6e0a88a70d6044b73f65a9d494810a5b1d94fb';
