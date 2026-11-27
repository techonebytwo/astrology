import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';

part 'profile.freezed.dart';

/// A saved person with cached chart highlights.
@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required int id,
    required BirthData birth,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? moonRasi,
    int? moonNakshatra,
    int? lagnaRasi,
  }) = _Profile;
}
