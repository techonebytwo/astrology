import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/dasa.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/yogam_result.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:jathagam/features/jathagam/chart_labels.dart';
import 'package:jathagam/features/jathagam/export/jathagam_export.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The whole Jathagam on one scrolling page.
class FullReportScreen extends ConsumerWidget {
  const FullReportScreen({required this.birth, super.key});

  final BirthData birth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final chart = ref.watch(chartProvider(birth));
    final content = ref.watch(contentProvider);
    return PageScaffold(
      appBar: AppBar(
        title: Text(l.fullView),
        actions: [
          if (chart.hasValue && content.hasValue)
            IconButton(
              tooltip: l.exportPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () => exportJathagamPdf(
                context,
                chart.value!,
                content.value!,
                ref.read(settingsProvider).chartStyle,
              ),
            ),
        ],
      ),
      body: switch ((chart, content)) {
        (AsyncData(value: final c), AsyncData(value: final t)) =>
          FullReportBody(chart: c, content: t),
        (AsyncError(), _) || (_, AsyncError()) => ErrorState(
          onRetry: () {
            ref
              ..invalidate(chartProvider(birth))
              ..invalidate(contentProvider);
          },
        ),
        _ => SkeletonList(label: l.calculating),
      },
    );
  }
}

class FullReportBody extends ConsumerWidget {
  const FullReportBody({required this.chart, required this.content, super.key});

  final JathagamChart chart;
  final AstroContent content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final b = chart.birth;
    final lang = context.lang;
    final style = ref.watch(settingsProvider.select((s) => s.chartStyle));
    final panchang = ref.watch(birthPanchangProvider(b)).value;
    final now = (ref.watch(clockProvider).value ?? DateTime.now()).toUtc();
    final running = VimshottariDasa.runningAt(chart.dasas, now);
    final split = splitYears(
      chart.dasaBalance.years,
      chart.settings.dasaYearLength.days,
    );

    Widget kv(String k, String v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              k,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textMuted,
              ),
            ),
          ),
          Expanded(child: Text(v, style: theme.textTheme.titleSmall)),
        ],
      ),
    );

    Widget section(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title),
          GlassCard(blur: false, child: child),
        ],
      ),
    );

    TableRow row(List<String> cells, {bool header = false}) => TableRow(
      decoration: header
          ? BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
            )
          : null,
      children: [
        for (final c in cells)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Text(
              c,
              style: header
                  ? theme.textTheme.labelMedium
                  : theme.textTheme.bodySmall,
            ),
          ),
      ],
    );

    final charts = [
      for (final navamsa in [false, true])
        JathagamChartView(
          data: navamsa ? ChartData.navamsa(chart) : ChartData.raasi(chart),
          style: style,
          titleLines: chartTitle(context, chart, navamsa: navamsa),
          animate: false,
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) => ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          section(
            l.birthDetails,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(b.name, style: theme.textTheme.headlineSmall),
                const SizedBox(height: Space.xs),
                kv(
                  l.dateOfBirth,
                  formatBirth(
                    b.year,
                    b.month,
                    b.day,
                    b.hour,
                    b.minute,
                    lang,
                    timeUnknown: b.timeUnknown,
                  ),
                ),
                kv(l.placeOfBirth, b.placeName),
                kv(
                  l.timeZone,
                  '${b.timeZone} · ${l.utcLabel(formatOffset(chart.utcOffset))}',
                ),
                kv(l.ayanamsa, formatDms(chart.ayanamsaValue)),
                kv(
                  l.lagnam,
                  '${n.rasis[chart.lagna.rasi]} ${formatDms(chart.lagna.degreeInRasi)}',
                ),
                kv(l.rasi, n.rasis[chart.moon.rasi]),
                kv(
                  l.star,
                  '${n.nakshatras[chart.moon.nakshatra]} · ${l.padamNote(chart.moon.padam)}',
                ),
                kv(
                  l.dasaBalanceShort,
                  '${n.planet(chart.dasaBalance.lord)} ${split.years}/${split.months}/${split.days}',
                ),
              ],
            ),
          ),
          section(
            l.birthPanchangam,
            panchang == null
                ? const Shimmer(height: 120)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      kv(l.weekday, n.weekday(panchang.vedicWeekday)),
                      kv(
                        l.tamilDateLabel,
                        l.tamilDate(
                          n.tamilMonths[panchang.tamilDate.month],
                          panchang.tamilDate.day,
                          l.tamilYearLabel(
                            n.tamilYears[panchang.tamilDate.yearIndex],
                          ),
                        ),
                      ),
                      kv(l.tithi, n.tithi(panchang.tithi)),
                      kv(l.nakshatra, n.nakshatras[panchang.nakshatra]),
                      kv(l.yogam, n.yogas[panchang.yogam]),
                      kv(l.karanam, n.karanas[panchang.karanam]),
                      kv(l.hora, n.planet(panchang.horaLord)),
                      kv(
                        l.sunrise,
                        formatTimeAt(panchang.sunrise, b.timeZone, lang),
                      ),
                    ],
                  ),
          ),
          section(
            '${l.raasiChart} · ${l.navamsamChart}',
            constraints.maxWidth >= 640
                ? Row(
                    children: [
                      Expanded(child: charts[0]),
                      const SizedBox(width: Space.sm),
                      Expanded(child: charts[1]),
                    ],
                  )
                : Column(
                    children: [
                      charts[0],
                      const SizedBox(height: Space.sm),
                      charts[1],
                    ],
                  ),
          ),
          section(
            l.tabPlanets,
            Table(
              columnWidths: const {
                0: FlexColumnWidth(1.2),
                3: FlexColumnWidth(1.6),
              },
              children: [
                row([
                  l.planet,
                  l.rasi,
                  l.degree,
                  l.star,
                  l.status,
                ], header: true),
                row([
                  l.lagnam,
                  n.rasis[chart.lagna.rasi],
                  formatDms(chart.lagna.degreeInRasi),
                  '${n.nakshatras[chart.lagna.nakshatra]}-${chart.lagna.padam}',
                  '',
                ]),
                for (final p in chart.planets)
                  row([
                    n.planet(p.planet),
                    n.rasis[p.rasi],
                    formatDms(p.degreeInRasi),
                    '${n.nakshatras[p.nakshatra]}-${p.padam}',
                    planetStatus(context, p).join(', '),
                  ]),
              ],
            ),
          ),
          section(
            l.tabBhava,
            Table(
              columnWidths: const {
                0: FlexColumnWidth(0.5),
                3: FlexColumnWidth(1.6),
              },
              children: [
                row(['#', l.rasi, l.lord, l.occupants], header: true),
                for (final h in chart.bhavas)
                  row([
                    '${h.number}',
                    n.rasis[h.rasi],
                    n.planet(h.lord),
                    h.occupants.map(n.planet).join(', '),
                  ]),
              ],
            ),
          ),
          section(
            l.tabDasa,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final md in chart.dasas)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      '${n.planet(md.lord)} ${l.mahaDasa}: ${l.periodRange(formatDateAt(md.start, b.timeZone, lang), formatDateAt(md.end, b.timeZone, lang))}',
                      style: (running.isNotEmpty && running.first == md
                          ? theme.textTheme.titleSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            )
                          : theme.textTheme.bodyMedium),
                    ),
                  ),
                if (running.isNotEmpty) ...[
                  const SizedBox(height: Space.xs),
                  Text(
                    '${l.runningNow}: ${n.planet(running.first.lord)} ${l.mahaDasa} — ${l.bhukti}',
                    style: theme.textTheme.labelLarge,
                  ),
                  for (final bh in running.first.children)
                    Text(
                      '• ${n.planet(bh.lord)}: ${l.periodRange(formatDateAt(bh.start, b.timeZone, lang), formatDateAt(bh.end, b.timeZone, lang))}',
                      style: (running.length > 1 && running[1] == bh
                          ? theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            )
                          : theme.textTheme.bodySmall),
                    ),
                ],
              ],
            ),
          ),
          section(
            l.tabYogam,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (chart.yogams.isEmpty) Text(l.noYogams),
                for (final y in chart.yogams)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        Icon(
                          y.kind == YogamKind.yogam
                              ? Icons.auto_awesome
                              : Icons.warning_amber_rounded,
                          size: 16,
                          color: y.kind == YogamKind.yogam
                              ? colors.good
                              : (y.cancelled ? colors.medium : colors.bad),
                        ),
                        const SizedBox(width: Space.xs),
                        Expanded(
                          child: Text(
                            '${content.yogamName(y.id)}${y.cancelled ? ' — ${l.cancelledLabel}' : ''}',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          section(
            l.tabPalan,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${l.lagnaPalan}: ${n.rasis[chart.lagna.rasi]}',
                  style: theme.textTheme.titleSmall,
                ),
                Text(content.lagna[chart.lagna.rasi]['text'] as String),
                const SizedBox(height: Space.sm),
                Text(
                  '${l.rasiPalan}: ${n.rasis[chart.moon.rasi]}',
                  style: theme.textTheme.titleSmall,
                ),
                Text(content.rasi[chart.moon.rasi]['text'] as String),
                const SizedBox(height: Space.sm),
                Text(
                  '${l.nakshatraPalan}: ${n.nakshatras[chart.moon.nakshatra]}',
                  style: theme.textTheme.titleSmall,
                ),
                Text(content.nakshatra[chart.moon.nakshatra]['text'] as String),
                Text(
                  ((content.nakshatra[chart.moon.nakshatra]['padam']
                          as List)[chart.moon.padam - 1])
                      as String,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          const KolamDivider(),
          Text(
            '${l.notReviewedNote}\n${l.disclaimer}',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: Space.lg),
        ],
      ),
    );
  }
}
