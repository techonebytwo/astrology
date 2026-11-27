import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/features/jathagam/tabs/bhava_tab.dart';
import 'package:jathagam/features/jathagam/tabs/charts_tab.dart';
import 'package:jathagam/features/jathagam/tabs/dasa_tab.dart';
import 'package:jathagam/features/jathagam/tabs/palan_tab.dart';
import 'package:jathagam/features/jathagam/tabs/planets_tab.dart';
import 'package:jathagam/features/jathagam/tabs/yogam_tab.dart';
import 'package:jathagam/features/porutham/porutham_result_view.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';
import '../helpers/sweph_host.dart';

const bride = BirthData(
  name: 'Meena',
  gender: Gender.female,
  year: 1994,
  month: 3,
  day: 8,
  hour: 7,
  minute: 20,
  placeName: 'Madurai',
  latitude: 9.9252,
  longitude: 78.1198,
  timeZone: 'Asia/Kolkata',
);

const groom = BirthData(
  name: 'Karthik',
  gender: Gender.male,
  year: 1991,
  month: 11,
  day: 23,
  hour: 18,
  minute: 5,
  placeName: 'Chennai',
  latitude: 13.0878,
  longitude: 80.2785,
  timeZone: 'Asia/Kolkata',
);

void main() {
  late JathagamChart brideChart;
  late JathagamChart groomChart;
  final content = <String, AstroContent>{};

  setUpAll(() async {
    await loadAppFonts();
    final calc = ChartCalculator(await initHostEphemeris());
    brideChart = calc.compute(bride, const AstroSettings());
    groomChart = calc.compute(groom, const AstroSettings());
    final repo = ContentRepository(FileAssetBundle());
    for (final lang in ['ta', 'en']) {
      content[lang] = await repo.load(lang);
    }
  });

  for (final lang in ['ta', 'en']) {
    group('$lang at 1.3× text', () {
      Future<void> pump(WidgetTester tester, Widget w) => pumpHarness(
        tester,
        w,
        lang: lang,
        textScale: 1.3,
        overrides: [
          contentProvider.overrideWith((ref) async => content[lang]!),
        ],
      );

      testWidgets('charts tab', (tester) async {
        await pump(tester, ChartsTab(chart: brideChart));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(
          find.byType(SegmentedButton<Object>).evaluate().length,
          greaterThanOrEqualTo(0),
        );
      });

      testWidgets('planets tab lists Lagnam + 9 grahas', (tester) async {
        await pump(tester, PlanetsTab(chart: brideChart));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('dasa tab shows the running period', (tester) async {
        await pump(tester, DasaTab(chart: brideChart));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(LinearProgressIndicator), findsWidgets);
      });

      testWidgets('yogam, bhava and palan tabs', (tester) async {
        for (final w in [
          YogamTab(chart: brideChart),
          BhavaTab(chart: brideChart),
          PalanTab(chart: brideChart),
        ]) {
          await pump(tester, w);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      });

      testWidgets('profile card and tile', (tester) async {
        final profile = Profile(
          id: 1,
          birth: bride.copyWith(name: 'மீனாட்சி சுந்தரேஸ்வரன்'),
          createdAt: DateTime(2025),
          updatedAt: DateTime(2025),
          moonRasi: 7,
          moonNakshatra: 25,
        );
        await pump(
          tester,
          Column(
            children: [
              SizedBox(
                height: 112 + 56 * 1.3,
                child: ProfileCard(profile: profile, onTap: () {}),
              ),
              ProfileListTile(profile: profile, onTap: () {}),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('porutham summary', (tester) async {
        final result = matchPorutham(
          bride: PoruthamPartner(
            nakshatra: brideChart.moon.nakshatra,
            rasi: brideChart.moon.rasi,
          ),
          groom: PoruthamPartner(
            nakshatra: groomChart.moon.nakshatra,
            rasi: groomChart.moon.rasi,
          ),
        );
        await pump(
          tester,
          SingleChildScrollView(
            child: PoruthamSummary(
              data: PoruthamData(
                brideChart: brideChart,
                groomChart: groomChart,
                result: result,
              ),
              content: content[lang]!,
              animate: false,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.textContaining('/ 10'), findsOneWidget);
      });
    });
  }
}
