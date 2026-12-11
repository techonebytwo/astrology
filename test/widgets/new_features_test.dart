import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/astro/chart_calculator.dart';
import 'package:jathagam/core/astro/kp.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/panchangam.dart';
import 'package:jathagam/core/astro/porutham.dart';
import 'package:jathagam/core/astro/porutham_extra.dart';
import 'package:jathagam/core/astro/prasna.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/jathagam/full_report_screen.dart';
import 'package:jathagam/features/porutham/porutham_result_view.dart';
import 'package:jathagam/features/prasna/kp_screen.dart';
import 'package:jathagam/features/prasna/prasna_screen.dart';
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
  late JathagamChart b;
  late JathagamChart g;
  late MomentPanchang birthPanchang;
  late KpChart kp;
  late PrasnaChart prasna;
  final content = <String, AstroContent>{};

  setUpAll(() async {
    await loadAppFonts();
    final eph = await initHostEphemeris();
    final calc = ChartCalculator(eph);
    b = calc.compute(bride, const AstroSettings());
    g = calc.compute(groom, const AstroSettings());
    birthPanchang = PanchangamCalculator(eph).atMoment(
      utc: resolveBirthTime(bride).utc,
      zone: bride.timeZone,
      latitude: bride.latitude,
      longitude: bride.longitude,
    );
    kp = KpCalculator(eph).horary(
      number: 108,
      queryUtc: DateTime.utc(2025, 6, 2, 6),
      latitude: 13.0878,
      longitude: 80.2785,
      localWeekday: DateTime.monday,
    );
    prasna = PrasnaCalculator(eph).compute(
      utc: DateTime.utc(2025, 6, 2, 6),
      placeName: 'Chennai',
      latitude: 13.0878,
      longitude: 80.2785,
      zone: 'Asia/Kolkata',
      arudhaRasi: 7,
      settings: const AstroSettings(),
    );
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
          birthPanchangProvider(bride)
              .overrideWith((ref) async => birthPanchang),
        ],
      );

      testWidgets('full page report', (tester) async {
        await pump(tester, FullReportBody(chart: b, content: content[lang]!));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        // Scroll to the end so every section is built and laid out.
        await tester.drag(find.byType(ListView), const Offset(0, -20000));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('porutham with dasa and nakshatra tables', (tester) async {
        PoruthamPartner p(JathagamChart c) =>
            PoruthamPartner(nakshatra: c.moon.nakshatra, rasi: c.moon.rasi);
        final data = PoruthamData(
          brideChart: b,
          groomChart: g,
          result: matchPorutham(bride: p(b), groom: p(g)),
          dasa: dasaPorutham(
            bride: b.dasas,
            groom: g.dasas,
            reference: DateTime.utc(2026),
          ),
          brideStars: nakshatraPoruthamTable(
            nakshatra: b.moon.nakshatra,
            rasi: b.moon.rasi,
          ),
          groomStars: nakshatraPoruthamTable(
            nakshatra: g.moon.nakshatra,
            rasi: g.moon.rasi,
            forGroom: true,
          ),
        );
        await pump(
          tester,
          SingleChildScrollView(
            child: PoruthamSummary(
              data: data,
              content: content[lang]!,
              animate: false,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        // Expand both star tables.
        for (final t in find.byType(ExpansionTile).evaluate().toList()) {
          await tester.ensureVisible(find.byWidget(t.widget));
          await tester.tap(find.byWidget(t.widget));
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull);
      });

      testWidgets('KP result', (tester) async {
        await pump(
          tester,
          SingleChildScrollView(
            child: KpResultView(
              chart: kp,
              question: KpQuestion.marriage,
              questionLabel: 'Marriage',
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('Prasna result', (tester) async {
        await pump(
          tester,
          SingleChildScrollView(
            child: PrasnaResultView(p: prasna, zone: 'Asia/Kolkata'),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    });
  }
}
