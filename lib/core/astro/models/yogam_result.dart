import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jathagam/core/astro/models/enums.dart';

part 'yogam_result.freezed.dart';

/// Kinds of results produced by the yogam rule engine.
enum YogamKind { yogam, dosham }

/// Result of one yogam / dosham rule that matched the chart.
@freezed
abstract class YogamResult with _$YogamResult {
  const factory YogamResult({
    /// Stable identifier, also the key into `yogam.json` content.
    required String id,
    required YogamKind kind,

    /// Planets that form the combination.
    @Default(<Planet>[]) List<Planet> planets,

    /// True when a classical cancellation (bhanga / exception) applies.
    @Default(false) bool cancelled,

    /// Machine-readable reason codes (localised by the UI), e.g.
    /// `fromLagna`, `ownSign`, `jupiterAspect`.
    @Default(<String>[]) List<String> reasons,
  }) = _YogamResult;
}
