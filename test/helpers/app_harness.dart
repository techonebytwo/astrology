import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/theme.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/l10n/gen/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

bool _fontsLoaded = false;

/// Loads the bundled fonts so goldens and layout tests use real glyphs
/// (flutter_test otherwise renders every glyph as a box).
Future<void> loadAppFonts() async {
  if (_fontsLoaded) return;
  final families = {
    'NotoSansTamil': ['Regular', 'Medium', 'SemiBold', 'Bold'],
    'NotoSerifTamil': ['Regular', 'SemiBold', 'Bold'],
    'Inter': ['Regular', 'Medium', 'SemiBold', 'Bold'],
  };
  for (final e in families.entries) {
    final loader = FontLoader(e.key);
    for (final w in e.value) {
      final bytes = File('assets/fonts/${e.key}-$w.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
  _fontsLoaded = true;
}

/// Pumps [child] inside the app's theme, localisation and provider scope.
Future<void> pumpHarness(
  WidgetTester tester,
  Widget child, {
  String lang = 'ta',
  Brightness brightness = Brightness.dark,
  double textScale = 1,
  Size size = const Size(400, 860),
  List<Override> overrides = const [],
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWith(
          (ref) => Stream.value(DateTime.utc(2025, 6, 2, 6)),
        ),
        settingsProvider.overrideWith(() => _FixedSettings(lang)),
        ...overrides,
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(brightness: brightness, tamil: lang == 'ta'),
        locale: Locale(lang),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(textScale),
            disableAnimations: true,
          ),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}

class _FixedSettings extends Settings {
  _FixedSettings(this.lang);

  final String lang;

  @override
  AppSettings build() => AppSettings(languageCode: lang, onboardingDone: true);
}

/// Asset bundle reading straight from the project directory (tests).
class FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(await File(key).readAsBytes());
}
