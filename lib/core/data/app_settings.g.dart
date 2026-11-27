// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  languageCode: json['languageCode'] as String? ?? 'ta',
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.dark,
  chartStyle:
      $enumDecodeNullable(_$ChartStyleEnumMap, json['chartStyle']) ??
      ChartStyle.south,
  astro: json['astro'] == null
      ? const AstroSettings()
      : AstroSettings.fromJson(json['astro'] as Map<String, dynamic>),
  defaultPlace: json['defaultPlace'] == null
      ? Place.chennai
      : Place.fromJson(json['defaultPlace'] as Map<String, dynamic>),
  onboardingDone: json['onboardingDone'] as bool? ?? false,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'languageCode': instance.languageCode,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'chartStyle': _$ChartStyleEnumMap[instance.chartStyle]!,
      'astro': instance.astro.toJson(),
      'defaultPlace': instance.defaultPlace.toJson(),
      'onboardingDone': instance.onboardingDone,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.dark: 'dark',
  AppThemeMode.light: 'light',
};

const _$ChartStyleEnumMap = {
  ChartStyle.south: 'south',
  ChartStyle.north: 'north',
  ChartStyle.east: 'east',
};
