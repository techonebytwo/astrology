import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/enums.dart';

part 'porutham_result.freezed.dart';

/// The ten Tamil marriage poruthams.
enum PoruthamKind {
  dinam,
  ganam,
  mahendram,
  streeDeergham,
  yoni,
  rasi,
  rasiAthipathi,
  vasiyam,
  rajju,
  vedhai,
}

/// Result of one porutham.
@freezed
abstract class PoruthamItem with _$PoruthamItem {
  const factory PoruthamItem({
    required PoruthamKind kind,
    required MatchStatus status,

    /// Reason code used to pick the explanation text, e.g. `count`,
    /// `sameGanam`, `enemyYoni`, `exception`.
    required String reason,

    /// Values interpolated into the explanation (counts, names...).
    @Default(<String, Object>{}) Map<String, Object> params,
  }) = _PoruthamItem;
}

/// Inputs for one partner.
@freezed
abstract class PoruthamPartner with _$PoruthamPartner {
  const factory PoruthamPartner({required int nakshatra, required int rasi}) =
      _PoruthamPartner;
}

/// Full matching result.
@freezed
abstract class PoruthamResult with _$PoruthamResult {
  const factory PoruthamResult({
    required PoruthamPartner bride,
    required PoruthamPartner groom,
    required List<PoruthamItem> items,
  }) = _PoruthamResult;

  const PoruthamResult._();

  /// Score out of 10 (good = 1, medium = 0.5, bad = 0).
  double get score => items.fold(0, (s, e) => s + e.status.score);

  /// Rajju mismatch is treated as a strong warning.
  bool get rajjuMismatch => items.any(
    (e) => e.kind == PoruthamKind.rajju && e.status == MatchStatus.bad,
  );
}
