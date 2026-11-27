import 'dart:math' as math;

import 'package:jathagam/core/data/city_database.dart';
import 'package:jathagam/core/data/place.dart';

/// Lower-case, accent-free, single-spaced form used for searching. Must
/// stay identical to `fold` in tool/build_cities_db.dart.
String foldPlaceName(String s) {
  const from = 'àáâãäåāăąçćčďèéêëēėęěìíîïīįıñńňòóôõöøōőùúûüūůűųýÿžźżšśşţťłđß';
  const to = 'aaaaaaaaacccdeeeeeeeeiiiiiiinnnoooooooouuuuuuuuyyzzzsssttldss';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().runes) {
    final str = String.fromCharCode(ch);
    final i = from.indexOf(str);
    b.write(i >= 0 ? to[i] : str);
  }
  return b.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// In-memory index entry.
class _Entry {
  _Entry(this.place, this.key, this.keyTa, this.alts);

  final Place place;
  final String key;
  final String? keyTa;
  final List<String> alts;
}

/// Offline city search over the bundled GeoNames table.
///
/// All ~23 000 rows are loaded once into memory (≈ 3 MB) so that every
/// keystroke is answered well within 50 ms: prefix matches first, then
/// word-prefix, alternate names and finally fuzzy (edit distance ≤ 1–2)
/// matches; within each tier Indian cities come first, then population.
class CityRepository {
  CityRepository(this._db);

  /// Builds a repository from preloaded places (tests).
  CityRepository.fromPlaces(List<Place> places, {Map<int, List<String>>? alts})
    : _db = null {
    _entries = [
      for (final p in places)
        _Entry(p, foldPlaceName(p.name), p.nameTa, alts?[p.id] ?? const []),
    ];
  }

  final CityDatabase? _db;
  List<_Entry>? _entries;

  Future<List<_Entry>> _load() async {
    if (_entries != null) return _entries!;
    final rows = await _db!.select(_db.cities).get();
    return _entries = [
      for (final r in rows)
        _Entry(
          Place(
            id: r.id,
            name: r.name,
            nameTa: r.nameTa,
            admin1: r.admin1,
            country: r.country,
            latitude: r.lat,
            longitude: r.lon,
            timeZone: r.tz,
            population: r.population,
          ),
          foldPlaceName(r.ascii),
          r.nameTa,
          r.alt.isEmpty ? const [] : r.alt.split('|'),
        ),
    ];
  }

  /// Preloads the index (call at startup in the background).
  Future<void> warmUp() => _load();

  Future<Place?> byId(int id) async {
    final all = await _load();
    for (final e in all) {
      if (e.place.id == id) return e.place;
    }
    return null;
  }

  Future<List<Place>> search(String query, {int limit = 30}) async {
    final q = foldPlaceName(query);
    if (q.isEmpty) return const [];
    final all = await _load();
    final scored = <(int, _Entry)>[];
    final fuzzyBudget = q.length >= 7 ? 2 : (q.length >= 4 ? 1 : 0);
    for (final e in all) {
      final tier = _tier(e, q, query.trim(), fuzzyBudget);
      if (tier != null) scored.add((tier, e));
    }
    scored.sort((a, b) {
      final t = a.$1.compareTo(b.$1);
      if (t != 0) return t;
      final ia = a.$2.place.country == 'IN' ? 0 : 1;
      final ib = b.$2.place.country == 'IN' ? 0 : 1;
      if (ia != ib) return ia - ib;
      return b.$2.place.population.compareTo(a.$2.place.population);
    });
    return [for (final s in scored.take(limit)) s.$2.place];
  }

  /// Lower tier = better. Null = no match.
  int? _tier(_Entry e, String q, String raw, int fuzzyBudget) {
    if (e.key == q) return 0;
    if (e.key.startsWith(q)) return 1;
    if (e.keyTa != null && raw.isNotEmpty && e.keyTa!.startsWith(raw)) {
      return 1;
    }
    if (e.key.contains(' $q') || e.key.contains('-$q')) return 2;
    for (final a in e.alts) {
      if (a.startsWith(q)) return 3;
    }
    if (fuzzyBudget > 0) {
      final head = e.key.length > q.length
          ? e.key.substring(0, q.length)
          : e.key;
      if (_withinDistance(head, q, fuzzyBudget)) return 4;
    }
    return null;
  }

  /// Bounded Levenshtein distance check.
  static bool _withinDistance(String a, String b, int max) {
    if ((a.length - b.length).abs() > max) return false;
    var prev = List<int>.generate(b.length + 1, (i) => i);
    for (var i = 1; i <= a.length; i++) {
      final cur = List<int>.filled(b.length + 1, 0)..[0] = i;
      var rowMin = cur[0];
      for (var j = 1; j <= b.length; j++) {
        final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
        cur[j] = math.min(
          math.min(cur[j - 1] + 1, prev[j] + 1),
          prev[j - 1] + cost,
        );
        rowMin = math.min(rowMin, cur[j]);
      }
      if (rowMin > max) return false;
      prev = cur;
    }
    return prev[b.length] <= max;
  }
}
