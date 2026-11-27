import 'package:freezed_annotation/freezed_annotation.dart';

part 'place.freezed.dart';
part 'place.g.dart';

/// A selectable place (city from the bundled DB or manual coordinates).
@freezed
abstract class Place with _$Place {
  const factory Place({
    required String name,
    required double latitude,
    required double longitude,
    required String timeZone,
    String? nameTa,
    String? admin1,
    String? country,
    @Default(0) int population,
    int? id,
  }) = _Place;

  const Place._();

  factory Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);

  /// Display name in the requested language with region and country.
  String label({required bool tamil}) {
    final base = tamil && nameTa != null ? nameTa! : name;
    final parts = [base, ?admin1, ?country];
    return parts.join(', ');
  }

  /// Default place for the Panchangam until the user picks one.
  static const chennai = Place(
    id: 1264527,
    name: 'Chennai',
    nameTa: 'சென்னை',
    admin1: 'Tamil Nadu',
    country: 'IN',
    latitude: 13.08784,
    longitude: 80.27847,
    timeZone: 'Asia/Kolkata',
    population: 4328063,
  );
}
