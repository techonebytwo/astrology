import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class PalanTab extends ConsumerWidget {
  const PalanTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final muted = AppColors.of(context).textMuted;
    final content = ref.watch(contentProvider);
    return content.when(
      loading: () => const SkeletonList(),
      error: (e, _) =>
          ErrorState(onRetry: () => ref.invalidate(contentProvider)),
      data: (c) {
        final lagna = c.lagna[chart.lagna.rasi];
        final rasi = c.rasi[chart.moon.rasi];
        final star = c.nakshatra[chart.moon.nakshatra];
        final padamNotes = (star['padam'] as List).cast<String>();
        Widget card(
          String heading,
          String title,
          String text, {
          String? extra,
          bool reviewed = false,
        }) => Padding(
          padding: const EdgeInsets.only(bottom: Space.sm),
          child: GlassCard(
            blur: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  heading,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: Space.xs),
                Text(text, style: theme.textTheme.bodyMedium),
                if (extra != null) ...[
                  const SizedBox(height: Space.xs),
                  Text(
                    extra,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (!reviewed)
                  Padding(
                    padding: const EdgeInsets.only(top: Space.xs),
                    child: Text(
                      l.notReviewedNote,
                      style: theme.textTheme.labelSmall?.copyWith(color: muted),
                    ),
                  ),
              ],
            ),
          ),
        );
        return ListView(
          padding: const EdgeInsets.all(Space.md),
          children: [
            card(
              l.lagnaPalan,
              n.rasis[chart.lagna.rasi],
              lagna['text'] as String,
              reviewed: lagna['reviewed'] as bool? ?? false,
            ),
            card(
              l.rasiPalan,
              n.rasis[chart.moon.rasi],
              rasi['text'] as String,
              reviewed: rasi['reviewed'] as bool? ?? false,
            ),
            card(
              l.nakshatraPalan,
              '${n.nakshatras[chart.moon.nakshatra]} · ${l.padamNote(chart.moon.padam)}',
              star['text'] as String,
              extra: padamNotes[chart.moon.padam - 1],
              reviewed: star['reviewed'] as bool? ?? false,
            ),
            const KolamDivider(),
            SectionHeader(l.planetInHouse),
            for (final p in chart.planets)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.sm),
                child: GlassCard(
                  blur: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${n.planet(p.planet)} · ${l.houseN(p.house)}',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ((c.planetInHouse[p.planet.name] as Map)['houses']
                                as List)[p.house - 1]
                            as String,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: Space.sm),
            Text(
              l.disclaimer,
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ],
        );
      },
    );
  }
}
