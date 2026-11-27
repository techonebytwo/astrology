import 'package:jathagam/core/astro/constants.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/planet_glyph.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart_labels.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class PlanetsTab extends StatelessWidget {
  const PlanetsTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final lagna = chart.lagna;
    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        _Row(
          leading: Text(
            n.lagnaAbbr,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          title: l.lagnam,
          rasi: n.rasis[lagna.rasi],
          degree: formatDms(lagna.degreeInRasi),
          star:
              '${n.nakshatras[lagna.nakshatra]} · ${l.padamNote(lagna.padam)}',
          lord: n.planet(nakshatraLordOf(lagna.longitude)),
          status: const [],
        ),
        for (final p in chart.planets)
          _Row(
            leading: PlanetGlyph(p.planet, size: 32),
            title: n.planet(p.planet),
            rasi: n.rasis[p.rasi],
            degree: formatDms(p.degreeInRasi),
            star: '${n.nakshatras[p.nakshatra]} · ${l.padamNote(p.padam)}',
            lord: n.planet(p.nakshatraLord),
            status: planetStatus(context, p),
            rasiLord: n.planet(rasiLords[p.rasi]),
          ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.leading,
    required this.title,
    required this.rasi,
    required this.degree,
    required this.star,
    required this.lord,
    required this.status,
    this.rasiLord,
  });

  final Widget leading;
  final String title;
  final String rasi;
  final String degree;
  final String star;
  final String lord;
  final List<String> status;
  final String? rasiLord;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final muted = AppColors.of(context).textMuted;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: GlassCard(
        blur: false,
        semanticLabel:
            '$title, ${l.rasi} $rasi $degree, ${l.star} $star, ${l.lord} $lord. ${status.join(', ')}',
        child: ExcludeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 40, child: Center(child: leading)),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        Text(degree, style: theme.textTheme.labelLarge),
                      ],
                    ),
                    Text(
                      '${l.rasi}: $rasi${rasiLord == null ? '' : ' ($rasiLord)'}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      '${l.star}: $star',
                      style: theme.textTheme.bodySmall?.copyWith(color: muted),
                    ),
                    Text(
                      '${l.lord}: $lord',
                      style: theme.textTheme.bodySmall?.copyWith(color: muted),
                    ),
                    if (status.isNotEmpty) ...[
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: Space.xs,
                        runSpacing: Space.xs,
                        children: [for (final s in status) InfoChip(label: s)],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
