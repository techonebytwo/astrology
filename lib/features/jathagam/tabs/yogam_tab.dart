import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/yogam_result.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/planet_glyph.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class YogamTab extends ConsumerWidget {
  const YogamTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final content = ref.watch(contentProvider);
    return content.when(
      loading: () => const SkeletonList(),
      error: (e, _) =>
          ErrorState(onRetry: () => ref.invalidate(contentProvider)),
      data: (c) {
        final yogams = chart.yogams
            .where((y) => y.kind == YogamKind.yogam)
            .toList();
        final doshams = chart.yogams
            .where((y) => y.kind == YogamKind.dosham)
            .toList();
        return ListView(
          padding: const EdgeInsets.all(Space.md),
          children: [
            SectionHeader(l.yogamsSection),
            if (yogams.isEmpty) Text(l.noYogams),
            for (final y in yogams) YogamCard(result: y, content: c),
            const SizedBox(height: Space.md),
            SectionHeader(l.doshamsSection),
            if (doshams.isEmpty) Text(l.noDoshams),
            for (final y in doshams) YogamCard(result: y, content: c),
            const SizedBox(height: Space.md),
            Text(
              l.disclaimer,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.of(context).textMuted),
            ),
          ],
        );
      },
    );
  }
}

class YogamCard extends StatelessWidget {
  const YogamCard({required this.result, required this.content, super.key});

  final YogamResult result;
  final AstroContent content;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final isDosham = result.kind == YogamKind.dosham;
    final color = !isDosham
        ? colors.good
        : result.cancelled
        ? colors.medium
        : colors.bad;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: GlassCard(
        blur: false,
        borderColor: color.withValues(alpha: 0.45),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                for (final p in result.planets.take(3))
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: PlanetGlyph(p, size: 24),
                  ),
                const SizedBox(width: Space.xs),
                Expanded(
                  child: Text(
                    content.yogamName(result.id),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xs),
            if (isDosham)
              Text(
                result.cancelled ? l.cancelledLabel : l.presentLabel,
                style: theme.textTheme.labelLarge?.copyWith(color: color),
              ),
            Text(
              content.yogamText(result.id),
              style: theme.textTheme.bodyMedium,
            ),
            if (result.reasons.isNotEmpty) ...[
              const SizedBox(height: Space.xs),
              Wrap(
                spacing: Space.xs,
                runSpacing: Space.xs,
                children: [
                  for (final r in result.reasons)
                    InfoChip(label: content.reason(r), color: color),
                ],
              ),
            ],
            if (result.planets.isNotEmpty) ...[
              const SizedBox(height: Space.xs),
              Text(
                result.planets.map(n.planet).join(', '),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
            ],
            if (!content.yogamReviewed(result.id))
              Padding(
                padding: const EdgeInsets.only(top: Space.xs),
                child: Text(
                  l.notReviewedNote,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
