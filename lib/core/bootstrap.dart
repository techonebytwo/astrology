import 'dart:io';

import 'package:flutter/services.dart';
import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// File-system locations prepared at startup.
class AppPaths {
  const AppPaths({
    required this.supportDir,
    required this.epheDir,
    required this.cityDbFile,
  });

  final Directory supportDir;
  final String epheDir;
  final File cityDbFile;
}

/// Version of the bundled city DB; bump when assets/cities/cities.db changes
/// so the copy in app storage is refreshed.
const int bundledCityDbVersion = 1;

/// Copies ephemeris files and the city database out of the asset bundle on
/// first launch (subsequent launches only check that the files exist).
Future<AppPaths> prepareAppFiles() async {
  final support = await getApplicationSupportDirectory();
  final epheDir = Directory(p.join(support.path, 'ephe'));
  if (!epheDir.existsSync()) epheDir.createSync(recursive: true);
  for (final name in ephemerisFileNames) {
    final f = File(p.join(epheDir.path, name));
    if (!f.existsSync()) {
      final data = await rootBundle.load('assets/ephe/$name');
      await f.writeAsBytes(data.buffer.asUint8List(), flush: true);
    }
  }
  final cityFile = File(
    p.join(support.path, 'cities_v$bundledCityDbVersion.db'),
  );
  if (!cityFile.existsSync()) {
    final data = await rootBundle.load('assets/cities/cities.db');
    final tmp = File('${cityFile.path}.tmp');
    await tmp.writeAsBytes(data.buffer.asUint8List(), flush: true);
    await tmp.rename(cityFile.path);
  }
  ensureTimeZones();
  return AppPaths(
    supportDir: support,
    epheDir: epheDir.path,
    cityDbFile: cityFile,
  );
}
