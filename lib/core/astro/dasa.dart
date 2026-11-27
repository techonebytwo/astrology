import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';

/// Vimshottari dasa calculator.
///
/// * The birth maha dasa belongs to the lord of the Moon's nakshatra.
/// * Balance = (remaining arc of the Moon in its nakshatra ÷ 13°20′) × years
///   of that dasa.
/// * Bhukti of lord B inside maha dasa M lasts `years(M) × years(B) / 120`;
///   sub-periods start from the parent's own lord and follow the
///   Vimshottari order. Antharam is derived the same way from the bhukti.
class VimshottariDasa {
  const VimshottariDasa(this.yearLength);

  final DasaYearLength yearLength;

  static const int totalYears = 120;

  Duration _years(double years) => Duration(
    microseconds: (years * yearLength.days * Duration.microsecondsPerDay)
        .round(),
  );

  /// Balance of the birth dasa for a sidereal Moon longitude.
  DasaBalance balance(double moonLongitude) {
    final lord = nakshatraLordOf(moonLongitude);
    final fraction = nakshatraRemainingArc(moonLongitude) / nakshatraArc;
    final years = fraction * vimshottariYears[lord]!;
    return DasaBalance(lord: lord, years: years, duration: _years(years));
  }

  /// Full timeline (maha dasa → bhukti → antharam) starting at the
  /// theoretical beginning of the birth maha dasa and covering 120 years.
  /// The first maha dasa therefore starts before [birthUtc]; use
  /// [DasaPeriod.isRunningAt] to find the current periods.
  List<DasaPeriod> timeline(double moonLongitude, DateTime birthUtc) {
    final bal = balance(moonLongitude);
    final firstYears = vimshottariYears[bal.lord]!.toDouble();
    final elapsed = _years(firstYears - bal.years);
    var cursor = birthUtc.toUtc().subtract(elapsed);
    final startIndex = vimshottariOrder.indexOf(bal.lord);
    final result = <DasaPeriod>[];
    for (var i = 0; i < 9; i++) {
      final lord = vimshottariOrder[(startIndex + i) % 9];
      final years = vimshottariYears[lord]!.toDouble();
      final end = cursor.add(_years(years));
      result.add(
        DasaPeriod(
          lord: lord,
          level: 1,
          start: cursor,
          end: end,
          children: _subPeriods(lord, years, cursor, 2),
        ),
      );
      cursor = end;
    }
    return result;
  }

  List<DasaPeriod> _subPeriods(
    Planet parentLord,
    double parentYears,
    DateTime start,
    int level,
  ) {
    final startIndex = vimshottariOrder.indexOf(parentLord);
    var cursor = start;
    final list = <DasaPeriod>[];
    for (var i = 0; i < 9; i++) {
      final lord = vimshottariOrder[(startIndex + i) % 9];
      final years = parentYears * vimshottariYears[lord]! / totalYears;
      final end = cursor.add(_years(years));
      list.add(
        DasaPeriod(
          lord: lord,
          level: level,
          start: cursor,
          end: end,
          children: level < 3
              ? _subPeriods(lord, years, cursor, level + 1)
              : const [],
        ),
      );
      cursor = end;
    }
    return list;
  }

  /// Chain of running periods [maha, bhukti, antharam] at [t] (may be
  /// shorter if [t] is outside the timeline).
  static List<DasaPeriod> runningAt(List<DasaPeriod> timeline, DateTime t) {
    final chain = <DasaPeriod>[];
    var level = timeline;
    while (true) {
      final match = level.where((p) => p.isRunningAt(t));
      if (match.isEmpty) break;
      chain.add(match.first);
      level = match.first.children;
    }
    return chain;
  }
}
