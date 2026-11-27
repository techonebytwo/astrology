import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/enums.dart';

part 'dasa_period.freezed.dart';

/// A Vimshottari period: level 1 = Maha Dasa, 2 = Bhukti, 3 = Antharam.
@freezed
abstract class DasaPeriod with _$DasaPeriod {
  const factory DasaPeriod({
    required Planet lord,
    required int level,
    required DateTime start,
    required DateTime end,
    @Default(<DasaPeriod>[]) List<DasaPeriod> children,
  }) = _DasaPeriod;

  const DasaPeriod._();

  bool isRunningAt(DateTime t) => !t.isBefore(start) && t.isBefore(end);

  /// Fraction (0..1) of this period elapsed at [t].
  double progressAt(DateTime t) {
    final total = end.difference(start).inMicroseconds;
    if (total <= 0) return 0;
    final done = t.difference(start).inMicroseconds;
    return (done / total).clamp(0.0, 1.0);
  }
}

/// Dasa balance at birth.
@freezed
abstract class DasaBalance with _$DasaBalance {
  const factory DasaBalance({
    required Planet lord,

    /// Remaining length of the birth maha dasa, in (dasa) years.
    required double years,

    /// Same balance as a duration, using the chosen dasa-year length.
    required Duration duration,
  }) = _DasaBalance;
}
