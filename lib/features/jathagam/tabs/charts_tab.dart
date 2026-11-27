import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/planet_glyph.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:jathagam/features/jathagam/chart_labels.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ChartsTab extends ConsumerStatefulWidget {
  const ChartsTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  ConsumerState<ChartsTab> createState() => _ChartsTabState();
}

class _ChartsTabState extends ConsumerState<ChartsTab>
    with AutomaticKeepAliveClientMixin {
  int _page = 0;

  @override
  bool get wantKeepAlive => true;

  void _showHouse(int rasi, {required bool navamsa}) {
    final c = widget.chart;
    final lagna = navamsa ? c.lagna.navamsaRasi : c.lagna.rasi;
    final house = houseFrom(lagna, rasi);
    final occupants = c.planets
        .where((p) => (navamsa ? p.navamsaRasi : p.rasi) == rasi)
        .toList();
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        final l = context.l10n;
        final n = context.names;
        final theme = Theme.of(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.md, 0, Space.md, Space.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.houseSheetTitle(n.rasis[rasi], house),
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: Space.xs),
                Text('${l.lord}: ${n.planet(rasiLords[rasi])}'),
                if (lagna == rasi)
                  Text(
                    l.lagnam,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                const SizedBox(height: Space.sm),
                Text(l.occupants, style: theme.textTheme.labelLarge),
                if (occupants.isEmpty) Text(l.noOccupants),
                for (final p in occupants)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: PlanetGlyph(p.planet),
                    title: Text(n.planet(p.planet)),
                    subtitle: Text(
                      [
                        formatDms(p.degreeInRasi),
                        '${n.nakshatras[p.nakshatra]} ${l.padamNote(p.padam)}',
                        ...planetStatus(context, p),
                      ].join(' · '),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l = context.l10n;
    final c = widget.chart;
    final style = ref.watch(settingsProvider.select((s) => s.chartStyle));
    final raasi = JathagamChartView(
      data: ChartData.raasi(c),
      style: style,
      titleLines: chartTitle(context, c, navamsa: false),
      onRasiTap: (r) => _showHouse(r, navamsa: false),
    );
    final navamsa = JathagamChartView(
      data: ChartData.navamsa(c),
      style: style,
      titleLines: chartTitle(context, c, navamsa: true),
      onRasiTap: (r) => _showHouse(r, navamsa: true),
    );
    Widget framed(String title, Widget chart) => GlassCard(
      blur: false,
      padding: const EdgeInsets.all(Space.sm),
      child: Column(
        children: [
          if (style == ChartStyle.north)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.xs),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          chart,
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;
        return ListView(
          padding: const EdgeInsets.all(Space.md),
          children: [
            Center(
              child: SegmentedButton<ChartStyle>(
                segments: [
                  ButtonSegment(
                    value: ChartStyle.south,
                    label: Text(l.southIndian),
                  ),
                  ButtonSegment(
                    value: ChartStyle.north,
                    label: Text(l.northIndian),
                  ),
                  ButtonSegment(
                    value: ChartStyle.east,
                    label: Text(l.eastIndian),
                  ),
                ],
                selected: {style},
                showSelectedIcon: false,
                onSelectionChanged: (s) => ref
                    .read(settingsProvider.notifier)
                    .update((x) => x.copyWith(chartStyle: s.first)),
              ),
            ),
            const SizedBox(height: Space.md),
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: framed(l.raasiChart, raasi)),
                  const SizedBox(width: Space.md),
                  Expanded(child: framed(l.navamsamChart, navamsa)),
                ],
              )
            else ...[
              SizedBox(
                height:
                    constraints.maxWidth -
                    Space.md * 2 +
                    (style == ChartStyle.north ? 56 : 24),
                child: PageView(
                  onPageChanged: (i) => setState(() => _page = i),
                  children: [
                    framed(l.raasiChart, raasi),
                    framed(l.navamsamChart, navamsa),
                  ],
                ),
              ),
              const SizedBox(height: Space.xs),
              ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final (i, t) in [
                      (0, l.raasiChart),
                      (1, l.navamsamChart),
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Space.xs,
                        ),
                        child: AnimatedDefaultTextStyle(
                          duration: Motion.fast,
                          style: Theme.of(context).textTheme.labelLarge!
                              .copyWith(
                                color: _page == i
                                    ? Theme.of(context).colorScheme.primary
                                    : AppColors.of(context).textMuted,
                              ),
                          child: Text(t),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: Space.sm),
            Text(
              '${l.tapToZoom}\n${l.ayanamsaValue(formatDms(c.ayanamsaValue))}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.of(context).textMuted),
            ),
          ],
        );
      },
    );
  }
}
