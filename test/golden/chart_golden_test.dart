// Golden tests for the chart painters.
//
// Regenerate with: flutter test --update-goldens test/golden
// Goldens are rendered on Linux CI; font rasterisation differs slightly on
// other platforms, so they are tagged and can be skipped locally with
// `--exclude-tags golden`.
@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';
import '../helpers/sweph_host.dart';

const birth = BirthData(
  name: 'Golden',
  gender: Gender.other,
  year: 1985,
  month: 7,
  day: 4,
  hour: 14,
  minute: 20,
  placeName: 'Chennai',
  latitude: 13.0878,
  longitude: 80.2785,
  timeZone: 'Asia/Kolkata',
);

void main() {
  late JathagamChart chart;

  setUpAll(() async {
    await loadAppFonts();
    chart = ChartCalculator(await initHostEphemeris())
        .compute(birth, const AstroSettings());
  });

  final cases = [
    (ChartStyle.south, 'ta', Brightness.dark, false),
    (ChartStyle.north, 'ta', Brightness.dark, false),
    (ChartStyle.east, 'ta', Brightness.dark, false),
    (ChartStyle.south, 'en', Brightness.light, false),
    (ChartStyle.south, 'ta', Brightness.dark, true),
  ];

  for (final (style, lang, brightness, navamsa) in cases) {
    final name =
        '${style.name}_${lang}_${brightness.name}${navamsa ? '_navamsa' : ''}';
    testWidgets(name, (tester) async {
      await pumpHarness(
        tester,
        Center(
          child: RepaintBoundary(
            child: Container(
              width: 360,
              padding: const EdgeInsets.all(8),
              color: brightness == Brightness.dark
                  ? const Color(0xFF15122B)
                  : const Color(0xFFFBF7EF),
              child: JathagamChartView(
                data: navamsa
                    ? ChartData.navamsa(chart)
                    : ChartData.raasi(chart),
                style: style,
                titleLines: [
                  if (navamsa) 'நவாம்சம்' else 'இராசி',
                  birth.name,
                  '04-07-1985',
                ],
                animate: false,
                zoomable: false,
              ),
            ),
          ),
        ),
        lang: lang,
        brightness: brightness,
        size: const Size(400, 400),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(RepaintBoundary).first,
        matchesGoldenFile('goldens/$name.png'),
      );
    });
  }

  testWidgets('every chart cell has a semantic label', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpHarness(
      tester,
      Center(
        child: SizedBox(
          width: 360,
          child: JathagamChartView(
            data: ChartData.raasi(chart),
            style: ChartStyle.south,
            titleLines: const ['இராசி'],
            animate: false,
            zoomable: false,
          ),
        ),
      ),
      size: const Size(400, 400),
    );
    await tester.pumpAndSettle();
    final moonRasi = chart.moon.rasi;
    const names = [
      'மேஷம்',
      'ரிஷபம்',
      'மிதுனம்',
      'கடகம்',
      'சிம்மம்',
      'கன்னி',
      'துலாம்',
      'விருச்சிகம்',
      'தனுசு',
      'மகரம்',
      'கும்பம்',
      'மீனம்',
    ];
    for (final n in names) {
      expect(find.semantics.byLabel(RegExp('^$n:')), findsOne, reason: n);
    }
    expect(
      find.semantics.byLabel(RegExp('^${names[moonRasi]}:.*சந்')),
      findsOne,
    );
    handle.dispose();
  });
}
