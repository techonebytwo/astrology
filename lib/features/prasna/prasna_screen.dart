import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/prasna.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_layouts.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:jathagam/features/prasna/moment_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// General Prasannam: chart of the moment (Udayam), the Arudam chosen by
/// the querent, and Panchangam / hora of that moment.
class PrasnaScreen extends ConsumerStatefulWidget {
  const PrasnaScreen({super.key});

  @override
  ConsumerState<PrasnaScreen> createState() => _PrasnaScreenState();
}

class _PrasnaScreenState extends ConsumerState<PrasnaScreen> {
  late PrasnaMoment _moment = PrasnaMoment(
    utc: DateTime.now().toUtc(),
    place: ref.read(settingsProvider).defaultPlace,
  );
  int? _arudha;
  bool _busy = false;
  PrasnaChart? _result;
  String? _error;

  Future<void> _compute() async {
    final l = context.l10n;
    if (_arudha == null) {
      setState(() => _error = l.chooseArudha);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref
          .read(astroEngineProvider)
          .prasna(
            utc: _moment.utc,
            placeName: _moment.place.label(tamil: false),
            latitude: _moment.place.latitude,
            longitude: _moment.place.longitude,
            zone: _moment.place.timeZone,
            arudhaRasi: _arudha!,
            settings: ref.read(settingsProvider).astro,
          );
      if (mounted) setState(() => _result = r);
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'prasna');
      if (mounted) setState(() => _error = l.errorTitle);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return PageScaffold(
      appBar: AppBar(title: Text(l.prasannam)),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          MomentPicker(
            value: _moment,
            onChanged: (m) => setState(() {
              _moment = m;
              _result = null;
            }),
          ),
          const SizedBox(height: Space.md),
          SectionHeader(l.chooseArudha),
          Text(l.arudhaHelp, style: theme.textTheme.bodySmall),
          const SizedBox(height: Space.xs),
          _ArudhaGrid(
            selected: _arudha,
            onSelected: (r) => setState(() {
              _arudha = r;
              _result = null;
            }),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: Space.xs),
              child: Text(
                _error!,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          const SizedBox(height: Space.md),
          FilledButton.icon(
            onPressed: _busy ? null : _compute,
            icon: const Icon(Icons.auto_awesome),
            label: Text(l.castPrasna),
          ),
          if (_result != null) ...[
            const SizedBox(height: Space.md),
            PrasnaResultView(p: _result!, zone: _moment.place.timeZone),
          ],
          const SizedBox(height: Space.md),
          Text(
            '${l.prasnaScopeNote}\n${l.disclaimer}',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.of(context).textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// Twelve rasis laid out like the South Indian chart for choosing Arudam.
class _ArudhaGrid extends StatelessWidget {
  const _ArudhaGrid({required this.selected, required this.onSelected});

  final int? selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.count(
        crossAxisCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var r = 0; r < 4; r++)
            for (var c = 0; c < 4; c++)
              () {
                final rasi = ChartLayouts.southGrid[r][c];
                if (rasi == null) return const SizedBox.shrink();
                final on = rasi == selected;
                return Semantics(
                  button: true,
                  selected: on,
                  label: n.rasis[rasi],
                  child: InkWell(
                    onTap: () => onSelected(rasi),
                    child: Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: on
                            ? theme.colorScheme.primary.withValues(alpha: 0.25)
                            : colors.glass,
                        border: Border.all(color: colors.chartLine),
                      ),
                      child: Text(
                        n.rasis[rasi],
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                  ),
                );
              }(),
        ],
      ),
    );
  }
}

class PrasnaResultView extends ConsumerWidget {
  const PrasnaResultView({required this.p, required this.zone, super.key});

  final PrasnaChart p;
  final String zone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final style = ref.watch(settingsProvider.select((s) => s.chartStyle));
    final pc = p.panchang;
    Widget kv(String k, String v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(k)),
          Expanded(child: Text(v, style: theme.textTheme.titleSmall)),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          blur: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kv(l.udayam, n.rasis[p.udayaRasi]),
              kv(l.arudam, n.rasis[p.arudhaRasi]),
              kv(l.udayamFromArudam, l.houseN(p.houseFromArudha(p.udayaRasi))),
              kv(l.weekday, n.weekday(pc.vedicWeekday)),
              kv(l.tithi, n.tithi(pc.tithi)),
              kv(l.nakshatra, n.nakshatras[pc.nakshatra]),
              kv(l.yogam, n.yogas[pc.yogam]),
              kv(l.karanam, n.karanas[pc.karanam]),
              kv(l.hora, n.planet(pc.horaLord)),
              kv(l.sunrise, formatTimeAt(pc.sunrise, zone, context.lang)),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        GlassCard(
          blur: false,
          padding: const EdgeInsets.all(Space.sm),
          child: JathagamChartView(
            data: ChartData.raasi(p.chart),
            style: style,
            titleLines: [l.prasannam, n.rasis[p.arudhaRasi]],
          ),
        ),
        const SizedBox(height: Space.sm),
        SectionHeader(l.housesFromArudam),
        GlassCard(
          blur: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final pl in p.chart.planets)
                kv(
                  n.planet(pl.planet),
                  '${n.rasis[pl.rasi]} ${formatDms(pl.degreeInRasi)} · ${l.houseN(p.houseFromArudha(pl.rasi))}',
                ),
            ],
          ),
        ),
      ],
    );
  }
}
