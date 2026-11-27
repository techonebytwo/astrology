import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/planet_glyph.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class BhavaTab extends StatelessWidget {
  const BhavaTab({required this.chart, super.key});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final muted = AppColors.of(context).textMuted;
    String pos(double lon) =>
        '${n.rasis[rasiOf(lon)]} ${formatDms(degreeInRasi(lon))}';
    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        Text(
          l.bhavaNote,
          style: theme.textTheme.bodySmall?.copyWith(color: muted),
        ),
        const SizedBox(height: Space.sm),
        for (final b in chart.bhavas)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.sm),
            child: GlassCard(
              blur: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${l.houseN(b.number)} · ${n.rasis[b.rasi]}',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        '${l.lord}: ${n.planet(b.lord)}',
                        style: theme.textTheme.labelLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.xs),
                  if (b.occupants.isEmpty)
                    Text(l.noOccupants, style: TextStyle(color: muted))
                  else
                    Wrap(
                      spacing: Space.sm,
                      runSpacing: Space.xs,
                      children: [
                        for (final p in b.occupants)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PlanetGlyph(p, size: 20),
                              const SizedBox(width: 4),
                              Text(n.planet(p)),
                            ],
                          ),
                      ],
                    ),
                  const SizedBox(height: Space.xs),
                  Text(
                    '${l.bhavaSandhi}: ${pos(b.sandhi)}   ${l.bhavaMadhya}: ${pos(b.madhya)}',
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
