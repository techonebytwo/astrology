import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/app/app.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/bootstrap.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/home/home_screen.dart';
import 'package:jathagam/features/onboarding/onboarding_screen.dart';
import 'package:jathagam/features/settings/settings_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/app_harness.dart';

void main() {
  setUpAll(loadAppFonts);

  Future<void> boot(
    WidgetTester tester,
    Map<String, Object> prefsValues,
  ) async {
    SharedPreferences.setMockInitialValues(prefsValues);
    final prefs = await SharedPreferences.getInstance();
    await tester.binding.setSurfaceSize(const Size(400, 860));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          appPathsProvider.overrideWithValue(
            AppPaths(
              supportDir: Directory.systemTemp,
              epheDir: 'assets/ephe',
              cityDbFile: File('assets/cities/cities.db'),
            ),
          ),
          clockProvider.overrideWith(
            (ref) => Stream.value(DateTime.utc(2025, 6, 2, 6)),
          ),
          profilesProvider.overrideWith(
            (ref) => Stream.value(const <Profile>[]),
          ),
          // Keep the Panchangam in its loading state (no isolate in widget tests).
          todayPanchangamProvider.overrideWith(
            (ref) => Completer<Panchangam>().future,
          ),
        ],
        child: const JathagamApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('first launch shows onboarding, skip leads home', (tester) async {
    await boot(tester, {});
    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text('தவிர்'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('புதிய ஜாதகம்'), findsWidgets);
    expect(find.text('இன்னும் ஜாதகம் இல்லை'), findsOneWidget);
    // Let the city-index warm-up timer fire.
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('settings opens from home and shows calculation options', (
    tester,
  ) async {
    await boot(tester, {
      'app_settings_v1': '{"languageCode":"en","onboardingDone":true}',
    });
    expect(find.byType(HomeScreen), findsOneWidget);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.text('Lahiri (Chitrapaksha)'), findsOneWidget);
    expect(find.text('Mean node'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
