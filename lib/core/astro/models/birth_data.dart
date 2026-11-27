import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/enums.dart';

part 'birth_data.freezed.dart';
part 'birth_data.g.dart';

/// Birth details as entered by the user (local civil time at the birth place).
@freezed
abstract class BirthData with _$BirthData {
  const factory BirthData({
    required String name,
    required Gender gender,
    required int year,
    required int month,
    required int day,
    required int hour,
    required int minute,
    required String placeName,
    required double latitude,
    required double longitude,

    /// IANA time-zone name, e.g. `Asia/Kolkata`.
    required String timeZone,
    @Default(0) int second,
    @Default(false) bool timeUnknown,
  }) = _BirthData;

  factory BirthData.fromJson(Map<String, dynamic> json) =>
      _$BirthDataFromJson(json);
}

/// Calculation options chosen in Settings.
@freezed
abstract class AstroSettings with _$AstroSettings {
  const factory AstroSettings({
    @Default(Ayanamsa.lahiri) Ayanamsa ayanamsa,
    @Default(NodeType.mean) NodeType nodeType,
    @Default(DasaYearLength.julian) DasaYearLength dasaYearLength,
  }) = _AstroSettings;

  factory AstroSettings.fromJson(Map<String, dynamic> json) =>
      _$AstroSettingsFromJson(json);
}
