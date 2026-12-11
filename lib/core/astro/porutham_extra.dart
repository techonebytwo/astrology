import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/dasa.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/astro/porutham.dart';

/// Grade of a star pairing in the Nakshatra Porutham table.
enum StarGrade { uthamam, madhyamam, adhamam }

/// One partner star (with its rasi; stars spanning two rasis appear twice).
class StarMatch {
  const StarMatch({
    required this.nakshatra,
    required this.rasi,
    required this.score,
    required this.rajjuOk,
    required this.vedhaiOk,
    required this.grade,
  });

  final int nakshatra;
  final int rasi;
  final double score;
  final bool rajjuOk;
  final bool vedhaiOk;
  final StarGrade grade;
}

/// Rasis covered by nakshatra [n] (one or two).
List<int> rasisOfNakshatra(int n) {
  final a = rasiOf(n * nakshatraArc + 0.001);
  final b = rasiOf((n + 1) * nakshatraArc - 0.001);
  return a == b ? [a] : [a, b];
}

/// Grade derived from the ten poruthams: Rajju and Vedhai must match;
/// then ≥ 7 / 10 is Uthamam, ≥ 5 is Madhyamam, otherwise Adhamam.
///
/// Printed almanac tables differ slightly; this table is derived from the
/// app's own porutham rules and is labelled as such in the UI.
StarGrade gradeOf(PoruthamResult r) {
  final rajju = !r.rajjuMismatch;
  final vedhai = r.items.any(
    (e) => e.kind == PoruthamKind.vedhai && e.status == MatchStatus.good,
  );
  if (!rajju || !vedhai) return StarGrade.adhamam;
  if (r.score >= 7) return StarGrade.uthamam;
  if (r.score >= 5) return StarGrade.madhyamam;
  return StarGrade.adhamam;
}

/// For a bride's star/rasi, every groom star with its grade (or the
/// reverse when [forGroom] is true: partner stars for a groom).
List<StarMatch> nakshatraPoruthamTable({
  required int nakshatra,
  required int rasi,
  bool forGroom = false,
}) {
  final out = <StarMatch>[];
  for (var n = 0; n < 27; n++) {
    for (final r in rasisOfNakshatra(n)) {
      final me = PoruthamPartner(nakshatra: nakshatra, rasi: rasi);
      final other = PoruthamPartner(nakshatra: n, rasi: r);
      final res = forGroom
          ? matchPorutham(bride: other, groom: me)
          : matchPorutham(bride: me, groom: other);
      out.add(
        StarMatch(
          nakshatra: n,
          rasi: r,
          score: res.score,
          rajjuOk: !res.rajjuMismatch,
          vedhaiOk: res.items.any(
            (e) =>
                e.kind == PoruthamKind.vedhai && e.status == MatchStatus.good,
          ),
          grade: gradeOf(res),
        ),
      );
    }
  }
  return out;
}

/// A maha dasa change of one partner close to a change of the other.
class DasaSandhi {
  const DasaSandhi({
    required this.brideChange,
    required this.groomChange,
    required this.gap,
  });

  /// The maha dasa that begins for each partner.
  final DasaPeriod brideChange;
  final DasaPeriod groomChange;
  final Duration gap;
}

/// Dasa-Bhukti Porutham (default rules, see [dasaPorutham]).
class DasaPoruthamResult {
  const DasaPoruthamResult({
    required this.reference,
    required this.brideRunning,
    required this.groomRunning,
    required this.sameMahaDasa,
    required this.sameBhukti,
    required this.sandhis,
    required this.brideUpcoming,
    required this.groomUpcoming,
  });

  final DateTime reference;

  /// [maha, bhukti, antharam] running at [reference].
  final List<DasaPeriod> brideRunning;
  final List<DasaPeriod> groomRunning;
  final bool sameMahaDasa;
  final bool sameBhukti;
  final List<DasaSandhi> sandhis;

  /// Maha dasas starting within the look-ahead window.
  final List<DasaPeriod> brideUpcoming;
  final List<DasaPeriod> groomUpcoming;

  /// Good when no sandhi clash and the partners do not run the same dasa.
  MatchStatus get status {
    if (sandhis.isNotEmpty) return MatchStatus.bad;
    if (sameMahaDasa) return MatchStatus.medium;
    return MatchStatus.good;
  }
}

/// Compares the partners' Vimshottari timelines from [reference]:
///
/// * Dasa sandhi — both partners begin a new maha dasa within
///   [sandhiWindow] (default 12 months) of each other during the next
///   [lookAhead] years — traditionally avoided.
/// * Same maha dasa running for both at [reference] — treated as medium.
///
/// These defaults reflect common Tamil practice; traditions differ, so the
/// UI marks them for review.
DasaPoruthamResult dasaPorutham({
  required List<DasaPeriod> bride,
  required List<DasaPeriod> groom,
  required DateTime reference,
  int lookAhead = 15,
  Duration sandhiWindow = const Duration(days: 365),
}) {
  final end = reference.add(Duration(days: (365.25 * lookAhead).round()));
  List<DasaPeriod> upcoming(List<DasaPeriod> t) => [
    for (final p in t)
      if (p.start.isAfter(reference) && p.start.isBefore(end)) p,
  ];
  final bu = upcoming(bride);
  final gu = upcoming(groom);
  final sandhis = <DasaSandhi>[
    for (final a in bu)
      for (final b in gu)
        if (a.start.difference(b.start).abs() <= sandhiWindow)
          DasaSandhi(
            brideChange: a,
            groomChange: b,
            gap: a.start.difference(b.start).abs(),
          ),
  ];
  final br = VimshottariDasa.runningAt(bride, reference);
  final gr = VimshottariDasa.runningAt(groom, reference);
  return DasaPoruthamResult(
    reference: reference,
    brideRunning: br,
    groomRunning: gr,
    sameMahaDasa: br.isNotEmpty && gr.isNotEmpty && br[0].lord == gr[0].lord,
    sameBhukti: br.length > 1 && gr.length > 1 && br[1].lord == gr[1].lord,
    sandhis: sandhis,
    brideUpcoming: bu,
    groomUpcoming: gu,
  );
}
