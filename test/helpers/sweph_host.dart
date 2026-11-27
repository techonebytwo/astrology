import 'dart:io';

import 'package:jathagam/core/astro/ephemeris_service.dart';
import 'package:path/path.dart' as p;

/// Path of the host Swiss Ephemeris library built by
/// `tool/build_sweph_host.sh`.
String hostSwephLibrary() {
  final name = Platform.isMacOS ? 'libsweph.dylib' : 'libsweph.so';
  final path = p.join(Directory.current.path, 'build', 'host', name);
  if (!File(path).existsSync()) {
    throw StateError(
      'Native Swiss Ephemeris library not found at $path.\n'
      'Run tool/build_sweph_host.sh before `flutter test`.',
    );
  }
  return path;
}

/// Bundled ephemeris directory (assets/ephe) used directly by tests.
String hostEpheDir() => p.join(Directory.current.path, 'assets', 'ephe');

Future<SwissEphemeris> initHostEphemeris() => SwissEphemeris.initialize(
  epheDir: hostEpheDir(),
  modulePath: hostSwephLibrary(),
);
