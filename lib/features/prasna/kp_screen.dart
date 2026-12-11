import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/kp.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/nakshatra.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/prasna/moment_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// KP Prasannam (horary) from a number 1–249.
class KpScreen extends ConsumerStatefulWidget {
  const KpScreen({super.key});

  @override
  ConsumerState<KpScreen> createState() => _KpScreenState();
}

class _KpScreenState extends ConsumerState<KpScreen> {
  final _number = TextEditingController();
  late PrasnaMoment _moment = PrasnaMoment(
    utc: DateTime.now().toUtc(),
    place: ref.read(settingsProvider).defaultPlace,
  );
  KpQuestion _question = KpQuestion.marriage;
  bool _busy = false;
  KpChart? _chart;
  String? _error;

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Future<void> _compute() async {
    final l = context.l10n;
    final n = int.tryParse(_number.text.trim());
    if (n == null || n < 1 || n > 249) {
      setState(() => _error = l.kpNumberInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final c = await ref
          .read(astroEngineProvider)
          .kpHorary(
            number: n,
            utc: _moment.utc,
            latitude: _moment.place.latitude,
            longitude: _moment.place.longitude,
            zone: _moment.place.timeZone,
          );
      if (mounted) setState(() => _chart = c);
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'kp');
      if (mounted) setState(() => _error = l.errorTitle);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _questionLabel(BuildContext context, KpQuestion q) {
    final l = context.l10n;
    return switch (q) {
      KpQuestion.marriage => l.kpqMarriage,
      KpQuestion.job => l.kpqJob,
      KpQuestion.health => l.kpqHealth,
      KpQuestion.property => l.kpqProperty,
      KpQuestion.childbirth => l.kpqChild,
      KpQuestion.foreignTravel => l.kpqTravel,
      KpQuestion.litigation => l.kpqLitigation,
      KpQuestion.education => l.kpqEducation,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return PageScaffold(
      appBar: AppBar(title: Text(l.kpPrasannam)),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          MomentPicker(
            value: _moment,
            onChanged: (m) => setState(() {
              _moment = m;
              _chart = null;
            }),
          ),
          const SizedBox(height: Space.md),
          TextField(
            controller: _number,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            decoration: InputDecoration(
              labelText: l.kpNumber,
              helperText: l.kpNumberHelp,
              errorText: _error,
            ),
            onChanged: (_) => setState(() => _chart = null),
          ),
          const SizedBox(height: Space.sm),
          DropdownButtonFormField<KpQuestion>(
            initialValue: _question,
            decoration: InputDecoration(labelText: l.kpQuestion),
            items: [
              for (final q in KpQuestion.values)
                DropdownMenuItem(
                  value: q,
                  child: Text(_questionLabel(context, q)),
                ),
            ],
            onChanged: (q) => setState(() => _question = q ?? _question),
          ),
          const SizedBox(height: Space.md),
          FilledButton.icon(
            onPressed: _busy ? null : _compute,
            icon: const Icon(Icons.auto_awesome),
            label: Text(l.castPrasna),
          ),
          if (_chart != null) ...[
            const SizedBox(height: Space.md),
            KpResultView(
              chart: _chart!,
              question: _question,
              questionLabel: _questionLabel(context, _question),
            ),
          ],
          const SizedBox(height: Space.md),
          Text(
            '${l.kpScopeNote}\n${l.disclaimer}',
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

class KpResultView extends StatelessWidget {
  const KpResultView({
    required this.chart,
    required this.question,
    required this.questionLabel,
    super.key,
  });

  final KpChart chart;
  final KpQuestion question;
  final String questionLabel;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final v = chart.verdict(question);
    String abbr(Planet p) => n.abbr(p);
    String houses(Iterable<int> h) => (h.toList()..sort()).join(', ');

    TableRow row(List<String> cells, {bool header = false}) => TableRow(
      decoration: header
          ? BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
            )
          : null,
      children: [
        for (final c in cells)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 3),
            child: Text(
              c,
              style: header
                  ? theme.textTheme.labelMedium
                  : theme.textTheme.bodySmall,
            ),
          ),
      ],
    );

    Widget card(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title),
          GlassCard(blur: false, child: child),
        ],
      ),
    );

    final rp = chart.rulingPlanets;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card(
          '${l.kpVerdict}: $questionLabel',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: StatusBadge(
                  v.favourable ? MatchStatus.good : MatchStatus.bad,
                ),
              ),
              const SizedBox(height: Space.xs),
              Text(
                l.kpVerdictDetail(
                  question.mainCusp,
                  n.planet(v.cuspSubLord),
                  n.planet(v.starLordOfSubLord),
                  houses(v.signified),
                ),
                style: theme.textTheme.bodyMedium,
              ),
              Text(
                l.kpHouses(
                  houses(question.favourable),
                  houses(question.adverse),
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
              Text(
                l.kpHits(houses(v.favourableHits), houses(v.adverseHits)),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        card(
          l.kpRulingPlanets,
          Text(
            [
              '${l.kpDayLord}: ${n.planet(rp['dayLord']!)}',
              '${l.kpMoonStar}: ${n.planet(rp['moonStarLord']!)}',
              '${l.kpMoonSign}: ${n.planet(rp['moonSignLord']!)}',
              '${l.kpLagnaStar}: ${n.planet(rp['lagnaStarLord']!)}',
              '${l.kpLagnaSign}: ${n.planet(rp['lagnaSignLord']!)}',
            ].join('\n'),
            style: theme.textTheme.bodyMedium,
          ),
        ),
        card(
          l.kpCusps,
          Table(
            columnWidths: const {
              0: FlexColumnWidth(0.5),
              1: FlexColumnWidth(1.6),
            },
            children: [
              row(['#', l.degree, l.kpSign, l.kpStar, l.kpSub], header: true),
              for (final c in chart.cusps)
                row([
                  '${c.house}',
                  '${n.rasis[rasiOf(c.longitude)]} ${formatDms(degreeInRasi(c.longitude))}',
                  abbr(c.lords.signLord),
                  abbr(c.lords.starLord),
                  abbr(c.lords.subLord),
                ]),
            ],
          ),
        ),
        card(
          l.tabPlanets,
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1.1),
              1: FlexColumnWidth(1.6),
            },
            children: [
              row([
                l.planet,
                l.degree,
                l.kpHouse,
                l.kpStar,
                l.kpSub,
              ], header: true),
              for (final p in chart.planets)
                row([
                  '${n.planet(p.planet)}${p.retrograde ? n.retroMark : ''}',
                  '${n.rasis[rasiOf(p.longitude)]} ${formatDms(degreeInRasi(p.longitude))}',
                  '${p.house}',
                  abbr(p.lords.starLord),
                  abbr(p.lords.subLord),
                ]),
            ],
          ),
        ),
        card(
          l.kpSignificators,
          Table(
            columnWidths: const {0: FlexColumnWidth(0.5)},
            children: [
              row(['#', 'A', 'B', 'C', 'D'], header: true),
              for (var h = 1; h <= 12; h++)
                row([
                  '$h',
                  for (final level in chart.significators[h]!)
                    if (level.isEmpty) '—' else level.map(abbr).join(' '),
                ]),
            ],
          ),
        ),
        Text(
          '${l.kpSignificatorsNote}\n${l.ayanamsaValue(formatDms(chart.ayanamsaValue))} (KP)',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }
}
