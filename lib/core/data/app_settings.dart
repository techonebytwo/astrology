import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/data/place.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppThemeMode { system, dark, light }

enum ChartStyle { south, north, east }

/// User preferences persisted with shared_preferences.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('ta') String languageCode,
    @Default(AppThemeMode.dark) AppThemeMode themeMode,
    @Default(ChartStyle.south) ChartStyle chartStyle,
    @Default(AstroSettings()) AstroSettings astro,
    @Default(Place.chennai) Place defaultPlace,
    @Default(false) bool onboardingDone,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
