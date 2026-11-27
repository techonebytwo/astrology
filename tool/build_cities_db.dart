// Builds assets/cities/cities.db from the GeoNames dump.
//
// Data: GeoNames (https://www.geonames.org/), CC BY 4.0. Download
// `cities15000.zip` (unzip it) and `admin1CodesASCII.txt` from
// https://download.geonames.org/export/dump/.
//
// Usage:
//   dart run tool/build_cities_db.dart \
//     --cities path/to/cities15000.txt \
//     --admin1 path/to/admin1CodesASCII.txt \
//     [--tamil tool/data/tamil_city_names.tsv] \
//     [--out assets/cities/cities.db]
//
// The output is a read-only SQLite database with one `cities` table that the
// app copies to its documents directory on first launch and opens with drift.
import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

/// Schema version, mirrored by `CityDatabase` in the app.
const schemaVersion = 1;

void main(List<String> args) {
  final opts = _parseArgs(args);
  final citiesPath = opts['cities'];
  if (citiesPath == null) {
    stderr.writeln(
      'usage: dart run tool/build_cities_db.dart --cities cities15000.txt '
      '[--admin1 admin1CodesASCII.txt] [--tamil tool/data/tamil_city_names.tsv] '
      '[--out assets/cities/cities.db]',
    );
    exit(64);
  }
  final out = opts['out'] ?? 'assets/cities/cities.db';
  final tamilPath = opts['tamil'] ?? 'tool/data/tamil_city_names.tsv';

  final admin1 = <String, String>{};
  if (opts['admin1'] != null) {
    for (final line in File(opts['admin1']!).readAsLinesSync()) {
      final c = line.split('\t');
      if (c.length >= 2) admin1[c[0]] = c[1];
    }
  }

  final tamilOverrides = <String, String>{};
  if (File(tamilPath).existsSync()) {
    for (final line in File(tamilPath).readAsLinesSync()) {
      if (line.startsWith('#') || line.trim().isEmpty) continue;
      final c = line.split('\t');
      tamilOverrides['${c[0]}|${c[1].toLowerCase()}'] = c[2].trim();
    }
  }

  final file = File(out);
  if (file.existsSync()) file.deleteSync();
  file.parent.createSync(recursive: true);
  final db = sqlite3.open(out)
    ..execute('PRAGMA journal_mode = OFF')
    ..execute('PRAGMA user_version = $schemaVersion')
    ..execute('''
      CREATE TABLE cities (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        ascii TEXT NOT NULL,
        name_ta TEXT,
        admin1 TEXT,
        country TEXT NOT NULL,
        lat REAL NOT NULL,
        lon REAL NOT NULL,
        tz TEXT NOT NULL,
        population INTEGER NOT NULL,
        alt TEXT NOT NULL
      )''')
    ..execute('''
      CREATE TABLE meta (key TEXT PRIMARY KEY, value TEXT NOT NULL)''');

  final tamilScript = RegExp('[஀-௿]');
  final insert = db.prepare(
    'INSERT INTO cities VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
  );
  var count = 0;
  var tamilCount = 0;
  final usedOverrides = <String>{};
  db.execute('BEGIN');
  for (final line in File(citiesPath).readAsLinesSync()) {
    // GeoNames "geoname" table columns (tab separated):
    // 0 geonameid, 1 name, 2 asciiname, 3 alternatenames, 4 latitude,
    // 5 longitude, 6 feature class, 7 feature code, 8 country code, 9 cc2,
    // 10 admin1, 11 admin2, 12 admin3, 13 admin4, 14 population,
    // 15 elevation, 16 dem, 17 timezone, 18 modification date.
    final c = line.split('\t');
    if (c.length < 19 || c[17].isEmpty) continue;
    final ascii = c[2].isEmpty ? c[1] : c[2];
    final alternates = c[3].isEmpty ? const <String>[] : c[3].split(',');
    final overrideKey = '${c[8]}|${ascii.toLowerCase()}';
    var nameTa = tamilOverrides[overrideKey];
    if (nameTa != null) {
      usedOverrides.add(overrideKey);
    } else {
      nameTa = _bestTamil(alternates.where(tamilScript.hasMatch));
    }
    if (nameTa != null) tamilCount++;
    final population = int.tryParse(c[14]) ?? 0;
    // Latin-script alternates (e.g. "Madras" for Chennai) for larger places.
    final alt = population >= 100000
        ? alternates
              .map(fold)
              .where(
                (a) =>
                    a.length >= 4 &&
                    RegExp(r'^[a-z][a-z \-]*$').hasMatch(a) &&
                    a != fold(ascii),
              )
              .toSet()
              .join('|')
        : '';
    insert.execute([
      int.parse(c[0]),
      c[1],
      ascii,
      nameTa,
      admin1['${c[8]}.${c[10]}'],
      c[8],
      double.parse(c[4]),
      double.parse(c[5]),
      c[17],
      population,
      alt,
    ]);
    count++;
  }
  db
    ..execute('COMMIT')
    ..execute('CREATE INDEX cities_ascii ON cities (ascii COLLATE NOCASE)')
    ..execute(
      "INSERT INTO meta VALUES ('source', 'GeoNames cities15000 (CC BY 4.0)')",
    )
    ..execute("INSERT INTO meta VALUES ('rows', '$count')")
    ..execute('VACUUM');
  insert.close();
  db.close();
  final unused = tamilOverrides.keys.toSet().difference(usedOverrides);
  stdout
    ..writeln('Wrote $count cities ($tamilCount with Tamil names) to $out')
    ..writeln('Unmatched Tamil overrides: ${unused.join(', ')}');
}

/// Lower-case, accent-free, single-spaced form used for searching. Must
/// stay identical to `foldPlaceName` in lib/core/data/city_repository.dart.
String fold(String s) {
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

/// Picks the most plausible Tamil name among GeoNames alternates: prefer
/// entries made only of Tamil script, without separators.
String? _bestTamil(Iterable<String> candidates) {
  final list = candidates.map((e) => e.trim()).toList();
  if (list.isEmpty) return null;
  final pure = list
      .where((e) => !e.contains(' - ') && RegExp(r'^[஀-௿\s]+$').hasMatch(e))
      .toList();
  if (pure.isNotEmpty) return pure.first;
  final m = RegExp(r'[஀-௿][஀-௿\s]*').firstMatch(list.first);
  return m?.group(0)?.trim();
}

Map<String, String> _parseArgs(List<String> args) {
  final out = <String, String>{};
  for (var i = 0; i < args.length - 1; i++) {
    if (args[i].startsWith('--')) out[args[i].substring(2)] = args[i + 1];
  }
  return out;
}
