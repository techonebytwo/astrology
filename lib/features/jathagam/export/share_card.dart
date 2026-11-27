import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:jathagam/features/jathagam/chart_labels.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The shareable image: header, Raasi + Navamsam, key facts.
class ShareCard extends StatelessWidget {
  const ShareCard({required this.chart, required this.style, super.key});

  final JathagamChart chart;
  final ChartStyle style;

  static const Size size = Size(720, 980);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final b = chart.birth;
    return Container(
      width: size.width,
      height: size.height,
      padding: const EdgeInsets.all(Space.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.backgroundTop, colors.backgroundBottom],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppLogo(size: 48),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.name, style: theme.textTheme.headlineMedium),
                    Text(
                      '${formatBirth(b.year, b.month, b.day, b.hour, b.minute, context.lang, timeUnknown: b.timeUnknown)} · ${b.placeName}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.textMuted,
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Text(
            '${l.rasi}: ${n.rasis[chart.moon.rasi]}   ${l.star}: ${n.nakshatras[chart.moon.nakshatra]} (${chart.moon.padam})   ${l.lagnam}: ${n.rasis[chart.lagna.rasi]}',
            style: theme.textTheme.titleMedium,
          ),
          const KolamDivider(),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: JathagamChartView(
                    data: ChartData.raasi(chart),
                    style: style,
                    titleLines: chartTitle(context, chart, navamsa: false),
                    animate: false,
                    zoomable: false,
                  ),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: JathagamChartView(
                    data: ChartData.navamsa(chart),
                    style: style,
                    titleLines: chartTitle(context, chart, navamsa: true),
                    animate: false,
                    zoomable: false,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${l.appTitle} · ${l.disclaimer}',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}
