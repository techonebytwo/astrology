import 'package:freezed_annotation/freezed_annotation.dart';

part 'panchangam.freezed.dart';

/// A [start, end) time window.
@freezed
abstract class TimeWindow with _$TimeWindow {
  const factory TimeWindow({required DateTime start, required DateTime end}) =
      _TimeWindow;

  const TimeWindow._();

  bool contains(DateTime t) => !t.isBefore(start) && t.isBefore(end);
}

/// An element (tithi, nakshatra, ...) with the time it ends.
@freezed
abstract class PanchangaElement with _$PanchangaElement {
  const factory PanchangaElement({
    /// Zero-based index into the respective name table.
    required int index,

    /// UTC instant at which this element ends (null if beyond search range).
    DateTime? endsAt,
  }) = _PanchangaElement;
}

/// The Tamil solar calendar date.
@freezed
abstract class TamilDate with _$TamilDate {
  const factory TamilDate({
    /// 0 = Chithirai … 11 = Panguni.
    required int month,

    /// Day of the month, 1-based.
    required int day,

    /// 0-based index in the 60-year cycle (0 = Prabhava).
    required int yearIndex,
  }) = _TamilDate;
}

/// Daily Panchangam for a place. All instants are UTC; the UI converts them
/// to the place's local time.
@freezed
abstract class Panchangam with _$Panchangam {
  const factory Panchangam({
    /// Local civil date (year, month, day at the place).
    required DateTime localDate,

    /// 1 = Monday … 7 = Sunday (ISO, same as [DateTime.weekday]).
    required int weekday,
    required TamilDate tamilDate,
    required PanchangaElement tithi,
    required PanchangaElement nakshatra,
    required PanchangaElement yogam,
    required PanchangaElement karanam,
    required DateTime sunrise,
    required DateTime sunset,
    required TimeWindow rahuKalam,
    required TimeWindow yamagandam,
    required TimeWindow kuligai,
    required List<TimeWindow> nallaNeram,
    required TimeWindow abhijit,
  }) = _Panchangam;
}
