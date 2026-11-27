import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/dasa.dart';
import 'package:jathagam/core/astro/models/enums.dart';

void main() {
  const dasa = VimshottariDasa(DasaYearLength.julian);
  final birth = DateTime.utc(2000, 1, 1, 12);

  test('years total 120', () {
    expect(vimshottariYears.values.fold<int>(0, (a, b) => a + b), 120);
  });

  test('Moon at start of Ashwini → full Ketu dasa balance', () {
    final b = dasa.balance(0);
    expect(b.lord, Planet.ketu);
    expect(b.years, closeTo(7, 1e-9));
  });

  test('Moon in middle of Bharani → half Venus balance', () {
    final b = dasa.balance(nakshatraArc * 1.5);
    expect(b.lord, Planet.venus);
    expect(b.years, closeTo(10, 1e-9));
  });

  test('timeline covers 120 years in Vimshottari order', () {
    final t = dasa.timeline(nakshatraArc * 1.5, birth);
    expect(t.length, 9);
    expect(t.map((e) => e.lord).toList(), [
      Planet.venus,
      Planet.sun,
      Planet.moon,
      Planet.mars,
      Planet.rahu,
      Planet.jupiter,
      Planet.saturn,
      Planet.mercury,
      Planet.ketu,
    ]);
    final span = t.last.end.difference(t.first.start);
    expect(span.inHours / 24, closeTo(120 * 365.25, 0.01));
    // Birth is half-way through Venus.
    expect(
      t.first.end.difference(birth).inHours / 24,
      closeTo(10 * 365.25, 0.01),
    );
    for (var i = 1; i < t.length; i++) {
      expect(t[i].start, t[i - 1].end);
    }
  });

  test('bhuktis sum to the maha dasa and start with its own lord', () {
    final t = dasa.timeline(100, birth);
    for (final md in t) {
      expect(md.children.length, 9);
      expect(md.children.first.lord, md.lord);
      expect(md.children.first.start, md.start);
      final drift = md.children.last.end.difference(md.end).inSeconds.abs();
      expect(drift, lessThan(5));
      for (final b in md.children) {
        expect(b.children.length, 9);
        expect(b.children.first.lord, b.lord);
      }
    }
  });

  test('Venus–Venus bhukti is 3 years 4 months', () {
    final t = dasa.timeline(nakshatraArc * 1.0, birth); // start of Bharani
    final vv = t.first.children.first;
    expect(
      vv.end.difference(vv.start).inHours / 24,
      closeTo(20 * 20 / 120 * 365.25, 0.01),
    );
  });

  test('360-day years scale the timeline', () {
    const savana = VimshottariDasa(DasaYearLength.savana);
    final b = savana.balance(0);
    expect(b.duration.inHours / 24, closeTo(7 * 360, 0.01));
  });

  test('runningAt finds a three-level chain', () {
    final t = dasa.timeline(200, birth);
    final chain = VimshottariDasa.runningAt(t, DateTime.utc(2030));
    expect(chain.length, 3);
    expect(chain.map((e) => e.level).toList(), [1, 2, 3]);
    expect(chain.first.isRunningAt(DateTime.utc(2030)), isTrue);
  });
}
