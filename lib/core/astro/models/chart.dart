import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/yogam_result.dart';

part 'chart.freezed.dart';

/// Position of one graha in the sidereal zodiac.
@freezed
abstract class PlanetPosition with _$PlanetPosition {
  const factory PlanetPosition({
    required Planet planet,

    /// Sidereal longitude in degrees [0, 360).
    required double longitude,

    /// Speed in longitude, degrees per day.
    required double speed,
    required int rasi,
    required double degreeInRasi,
    required int nakshatra,
    required int padam,
    required Planet nakshatraLord,
    required bool retrograde,
    required bool combust,
    required Dignity dignity,
    required int navamsaRasi,

    /// Whole-sign house from the Lagnam (1..12).
    required int house,
  }) = _PlanetPosition;
}

/// The Lagnam (sidereal ascendant).
@freezed
abstract class LagnaPosition with _$LagnaPosition {
  const factory LagnaPosition({
    required double longitude,
    required int rasi,
    required double degreeInRasi,
    required int nakshatra,
    required int padam,
    required int navamsaRasi,
  }) = _LagnaPosition;
}

/// One bhava (house).
@freezed
abstract class Bhava with _$Bhava {
  const factory Bhava({
    /// 1..12
    required int number,

    /// Whole-sign rasi of this house.
    required int rasi,
    required Planet lord,
    required List<Planet> occupants,

    /// Sripati bhava madhya (house middle), sidereal degrees.
    required double madhya,

    /// Sripati bhava sandhi (house start), sidereal degrees.
    required double sandhi,
  }) = _Bhava;
}

/// A fully computed Jathagam.
@freezed
abstract class JathagamChart with _$JathagamChart {
  const factory JathagamChart({
    required BirthData birth,
    required AstroSettings settings,
    required DateTime utc,

    /// Resolved UTC offset of the birth place on the birth date.
    required Duration utcOffset,
    required double julianDayUt,
    required double ayanamsaValue,
    required LagnaPosition lagna,
    required List<PlanetPosition> planets,
    required List<Bhava> bhavas,
    required DasaBalance dasaBalance,
    required List<DasaPeriod> dasas,
    required List<YogamResult> yogams,
  }) = _JathagamChart;

  const JathagamChart._();

  PlanetPosition planet(Planet p) => planets.firstWhere((e) => e.planet == p);

  PlanetPosition get moon => planet(Planet.moon);
}
