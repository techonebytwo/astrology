import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/planet_glyph.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class DasaTab extends ConsumerWidget {
  const DasaTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final now = (ref.watch(clockProvider).value ?? DateTime.now()).toUtc();
    final bal = chart.dasaBalance;
    final split = splitYears(bal.years, chart.settings.dasaYearLength.days);
    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        GlassCard(
          blur: false,
          child: Text(
            l.dasaBalance(
              n.planet(bal.lord),
              split.years,
              split.months,
              split.days,
            ),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: Space.sm),
        for (final md in chart.dasas)
          _PeriodTile(period: md, now: now, zone: chart.birth.timeZone),
      ],
    );
  }
}

class _PeriodTile extends StatelessWidget {
  const _PeriodTile({
    required this.period,
    required this.now,
    required this.zone,
  });

  final DasaPeriod period;
  final DateTime now;
  final String zone;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final running = period.isRunningAt(now);
    final lang = context.lang;
    final range = l.periodRange(
      formatDateAt(period.start, zone, lang),
      formatDateAt(period.end, zone, lang),
    );
    final levelLabel = switch (period.level) {
      1 => l.mahaDasa,
      2 => l.bhukti,
      _ => l.antharam,
    };
    final title = Row(
      children: [
        PlanetGlyph(period.lord, size: period.level == 1 ? 30 : 22),
        const SizedBox(width: Space.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${n.planet(period.lord)} · $levelLabel',
                style: period.level == 1
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.titleSmall,
              ),
              Text(
                range,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
              if (running) const SizedBox(height: 4),
              if (running)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(Radii.pill),
                  ),
                  child: Text(
                    l.runningNow,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
    final progress = running
        ? Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Radii.pill),
              child: LinearProgressIndicator(
                value: period.progressAt(now),
                minHeight: 6,
              ),
            ),
          )
        : const SizedBox.shrink();

    if (period.children.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: Space.xs),
        child: Column(children: [title, progress]),
      );
    }
    final tile = Theme(
      data: theme.copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: running && period.level == 1,
        tilePadding: const EdgeInsets.symmetric(horizontal: Space.sm),
        childrenPadding: const EdgeInsets.only(
          left: Space.md,
          right: Space.xs,
          bottom: Space.xs,
        ),
        title: Column(children: [title, progress]),
        children: [
          for (final c in period.children)
            _PeriodTile(period: c, now: now, zone: zone),
        ],
      ),
    );
    if (period.level > 1) return tile;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: GlassCard(
        blur: false,
        padding: EdgeInsets.zero,
        borderColor: running
            ? theme.colorScheme.primary.withValues(alpha: 0.6)
            : null,
        child: tile,
      ),
    );
  }
}
