import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:jathagam/app/app_root.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final support = await getApplicationSupportDirectory();
  final logger = await AppLogger.init(support);

  // Global error handling → local log file only (no remote reporting).
  FlutterError.onError = (details) {
    logger.error(details.exception, details.stack, 'FlutterError');
    if (kDebugMode) FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    logger.error(error, stack, 'PlatformDispatcher');
    return true;
  };

  _registerLicences();
  final prefs = await SharedPreferences.getInstance();
  logger.info('App start');
  runApp(AppRoot(prefs: prefs));
}

/// Adds licences of bundled data and fonts to the in-app licence page.
void _registerLicences() {
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      ['Jathagam'],
      'Jathagam is free software: you can redistribute it and/or modify it '
      'under the terms of the GNU Affero General Public License version 3. '
      'Complete source code: https://github.com/techonebytwo/astrology',
    );
    yield const LicenseEntryWithLineBreaks(
      ['Swiss Ephemeris'],
      'Swiss Ephemeris, Copyright (C) 1997-2021 Astrodienst AG, Switzerland. '
      'Used under the GNU Affero General Public License v3 (AGPL-3.0). '
      'Ephemeris files sepl_18, semo_18, seas_18 are bundled.',
    );
    yield const LicenseEntryWithLineBreaks(
      ['GeoNames'],
      'City data from GeoNames (https://www.geonames.org/), licensed under the '
      'Creative Commons Attribution 4.0 License (CC BY 4.0). The data was '
      'filtered (cities15000) and re-indexed for offline search.',
    );
    yield LicenseEntryWithLineBreaks(const [
      'Noto Sans Tamil',
      'Noto Serif Tamil',
    ], await rootBundle.loadString('assets/fonts/OFL-NotoTamil.txt'));
    yield LicenseEntryWithLineBreaks(const [
      'Inter',
    ], await rootBundle.loadString('assets/fonts/OFL-Inter.txt'));
  });
}
