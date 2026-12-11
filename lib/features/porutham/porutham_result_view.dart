import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/dasa_period.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham_extra.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/export/offscreen.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

class PoruthamData {
  const PoruthamData({
    required this.brideChart,
    required this.groomChart,
    required this.result,
    this.dasa,
    this.brideStars = const [],
    this.groomStars = const [],
  });

  final JathagamChart brideChart;
  final JathagamChart groomChart;
  final PoruthamResult result;
  final DasaPoruthamResult? dasa;

  /// Nakshatra Porutham: groom stars graded for this bride.
  final List<StarMatch> brideStars;

  /// Bride stars graded for this groom.
  final List<StarMatch> groomStars;
}

enum SevvaiStatus { none, present, cancelled }

SevvaiStatus sevvaiOf(JathagamChart c) {
  for (final y in c.yogams) {
    if (y.id == 'sevvaiDosham') {
      return y.cancelled ? SevvaiStatus.cancelled : SevvaiStatus.present;
    }
  }
  return SevvaiStatus.none;
}

/// Localised explanation of one porutham item.
String poruthamExplanation(
  BuildContext context,
  AstroContent content,
  PoruthamItem item,
) {
  final kind = content.poruthamKind(item.kind.name);
  final reasons = Map<String, dynamic>.from(kind['reasons'] as Map);
  final template = reasons[item.reason] as String? ?? '';
  final n = context.names;
  final params = <String, Object>{};
  item.params.forEach((k, v) {
    final value = '$v';
    params[k] = switch (item.kind) {
      PoruthamKind.ganam => content.term('gana', value),
      PoruthamKind.yoni => content.term('yoni', value),
      PoruthamKind.rajju => content.term('rajju', value),
      PoruthamKind.rasiAthipathi => n.planet(Planet.values.byName(value)),
      _ => value,
    };
  });
  return AstroContent.fill(template, params);
}

class PoruthamResultView extends ConsumerWidget {
  const PoruthamResultView({required this.data, super.key});

  final PoruthamData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(contentProvider);
    return content.when(
      loading: () => const SkeletonList(),
      error: (e, _) =>
          ErrorState(onRetry: () => ref.invalidate(contentProvider)),
      data: (c) => ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          PoruthamSummary(data: data, content: c, animate: true),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _share(context, c, pdf: false),
                  icon: const Icon(Icons.image_outlined),
                  label: Text(context.l10n.shareImage),
                ),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _share(context, c, pdf: true),
                  icon: const Icon(Icons.picture_as_pdf_outlined),
                  label: Text(context.l10n.exportPdf),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _share(
    BuildContext context,
    AstroContent content, {
    required bool pdf,
  }) async {
    final errorText = context.l10n.errorTitle;
    final messenger = ScaffoldMessenger.of(context);
    try {
      const size = Size(595, 1100);
      final png = await renderWidgetToPng(
        context,
        Container(
          width: size.width,
          color: Theme.of(context).colorScheme.surface,
          padding: const EdgeInsets.all(Space.md),
          child: PoruthamSummary(
            data: data,
            content: content,
            animate: false,
            showStarTables: false,
          ),
        ),
        logicalSize: size,
        pixelRatio: 2.5,
      );
      final dir = await getTemporaryDirectory();
      final File file;
      if (pdf) {
        final doc = pw.Document(title: 'Porutham')
          ..addPage(
            pw.Page(
              pageFormat: PdfPageFormat(size.width, size.height),
              margin: pw.EdgeInsets.zero,
              build: (_) => pw.Image(pw.MemoryImage(png)),
            ),
          );
        file = File('${dir.path}/porutham.pdf');
        await file.writeAsBytes(await doc.save());
      } else {
        file = File('${dir.path}/porutham.png');
        await file.writeAsBytes(png);
      }
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile(file.path, mimeType: pdf ? 'application/pdf' : 'image/png'),
          ],
        ),
      );
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'share porutham');
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
    }
  }
}

/// Score ring, ten items, Sevvai comparison and disclaimer.
class PoruthamSummary extends StatelessWidget {
  const PoruthamSummary({
    required this.data,
    required this.content,
    required this.animate,
    super.key,
    this.showStarTables = true,
  });

  final PoruthamData data;
  final AstroContent content;
  final bool animate;

  /// The 27-star tables are long; they are left out of the share image.
  final bool showStarTables;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final r = data.result;
    final score = r.score;
    final scoreText = score == score.roundToDouble()
        ? score.toStringAsFixed(0)
        : score.toStringAsFixed(1);
    final bride = data.brideChart;
    final groom = data.groomChart;
    String star(JathagamChart c) =>
        '${n.nakshatras[c.moon.nakshatra]} · ${n.rasis[c.moon.rasi]}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        GlassCard(
          blur: false,
          child: Column(
            children: [
              Semantics(
                label: l.scoreOutOf(scoreText),
                child: ScoreRing(
                  score: score,
                  animate: animate && !Motion.reduced(context),
                ),
              ),
              const SizedBox(height: Space.sm),
              Text(
                '${l.chooseBride}: ${bride.birth.name} — ${star(bride)}',
                textAlign: TextAlign.center,
              ),
              Text(
                '${l.chooseGroom}: ${groom.birth.name} — ${star(groom)}',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        if (r.rajjuMismatch) ...[
          const SizedBox(height: Space.sm),
          Container(
            padding: const EdgeInsets.all(Space.sm),
            decoration: BoxDecoration(
              color: colors.bad.withValues(alpha: 0.12),
              borderRadius: Radii.buttonRadius,
              border: Border.all(color: colors.bad.withValues(alpha: 0.5)),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_rounded, color: colors.bad),
                const SizedBox(width: Space.xs),
                Expanded(child: Text(l.rajjuWarning)),
              ],
            ),
          ),
        ],
        const SizedBox(height: Space.sm),
        SectionHeader(l.dasavidhaPorutham),
        for (final item in r.items)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.xs),
            child: GlassCard(
              blur: false,
              padding: const EdgeInsets.symmetric(
                horizontal: Space.md,
                vertical: Space.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: Space.xs,
                    runSpacing: Space.xxs,
                    children: [
                      Text(
                        content.poruthamKind(item.kind.name)['name'] as String,
                        style: theme.textTheme.titleMedium,
                      ),
                      StatusBadge(item.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    poruthamExplanation(context, content, item),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        const KolamDivider(),
        SectionHeader(l.sevvaiComparison),
        _SevvaiRow(name: bride.birth.name, status: sevvaiOf(bride)),
        _SevvaiRow(name: groom.birth.name, status: sevvaiOf(groom)),
        const SizedBox(height: Space.xs),
        Text(
          _activeSevvai(sevvaiOf(bride)) == _activeSevvai(sevvaiOf(groom))
              ? l.sevvaiBalanced
              : l.sevvaiUnbalanced,
          style: theme.textTheme.bodyMedium,
        ),
        if (data.dasa != null) ...[
          const KolamDivider(),
          DasaPoruthamSection(data: data),
        ],
        if (showStarTables && data.brideStars.isNotEmpty) ...[
          const KolamDivider(),
          SectionHeader(l.nakshatraPorutham),
          Text(
            l.nakshatraPoruthamNote,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: Space.xs),
          StarTableCard(
            title: l.starsForBride(n.nakshatras[bride.moon.nakshatra]),
            matches: data.brideStars,
            highlight: groom.moon.nakshatra,
          ),
          const SizedBox(height: Space.xs),
          StarTableCard(
            title: l.starsForGroom(n.nakshatras[groom.moon.nakshatra]),
            matches: data.groomStars,
            highlight: bride.moon.nakshatra,
          ),
        ],
        const SizedBox(height: Space.md),
        Text(
          '${l.poruthamDisclaimer}\n${l.disclaimer}',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }

  static bool _activeSevvai(SevvaiStatus s) => s == SevvaiStatus.present;
}

class _SevvaiRow extends StatelessWidget {
  const _SevvaiRow({required this.name, required this.status});

  final String name;
  final SevvaiStatus status;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = AppColors.of(context);
    final (label, color) = switch (status) {
      SevvaiStatus.none => (l.sevvaiNone, colors.good),
      SevvaiStatus.cancelled => (l.sevvaiCancelled, colors.medium),
      SevvaiStatus.present => (l.sevvaiPresent, colors.bad),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 2),
          InfoChip(label: label, color: color),
        ],
      ),
    );
  }
}

/// Animated ring showing x / 10.
class ScoreRing extends StatelessWidget {
  const ScoreRing({required this.score, required this.animate, super.key});

  final double score;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final color = score >= 7
        ? colors.good
        : score >= 5
        ? colors.medium
        : colors.bad;
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: animate ? 0 : score, end: score),
        duration: animate ? const Duration(milliseconds: 1200) : Duration.zero,
        curve: Motion.curve,
        builder: (context, v, _) => SizedBox.square(
          dimension: 168,
          child: CustomPaint(
            painter: _RingPainter(v / 10, color, colors.glassBorder),
            child: Center(
              child: Text(
                l.scoreOutOf(v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1)),
                style: theme.textTheme.headlineMedium?.copyWith(color: color),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.fraction, this.color, this.track);

  final double fraction;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(10);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round
      ..color = track;
    canvas.drawArc(rect, 0, math.pi * 2, false, base);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: math.pi * 1.5,
        colors: [color.withValues(alpha: 0.6), color],
      ).createShader(rect);
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * fraction, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.color != color;
}

/// Dasa-Bhukti Porutham: running periods side by side, sandhi warnings and
/// upcoming maha dasa changes.
class DasaPoruthamSection extends StatelessWidget {
  const DasaPoruthamSection({required this.data, super.key});

  final PoruthamData data;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final d = data.dasa!;
    final lang = context.lang;
    String date(DateTime t, JathagamChart c) =>
        formatDateAt(t, c.birth.timeZone, lang);
    String chain(List<DasaPeriod> r) =>
        r.take(2).map((p) => n.planet(p.lord)).join(' / ');

    Widget person(
      String role,
      JathagamChart c,
      List<DasaPeriod> running,
      List<DasaPeriod> upcoming,
    ) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$role: ${c.birth.name}', style: theme.textTheme.titleSmall),
          Text(
            '${l.mahaDasa} / ${l.bhukti}: ${chain(running)}',
            style: theme.textTheme.bodySmall,
          ),
          if (running.length > 1)
            Text(
              l.periodRange(date(running[1].start, c), date(running[1].end, c)),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
          const SizedBox(height: 4),
          Text(l.upcomingDasa, style: theme.textTheme.labelMedium),
          for (final p in upcoming)
            Text(
              '${n.planet(p.lord)} — ${date(p.start, c)}',
              style: theme.textTheme.bodySmall,
            ),
          if (upcoming.isEmpty) Text('—', style: theme.textTheme.bodySmall),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(l.dasaPorutham, trailing: StatusBadge(d.status)),
        GlassCard(
          blur: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  person(
                    l.chooseBride,
                    data.brideChart,
                    d.brideRunning,
                    d.brideUpcoming,
                  ),
                  const SizedBox(width: Space.sm),
                  person(
                    l.chooseGroom,
                    data.groomChart,
                    d.groomRunning,
                    d.groomUpcoming,
                  ),
                ],
              ),
              const SizedBox(height: Space.sm),
              if (d.sandhis.isEmpty)
                Text(l.noDasaSandhi, style: theme.textTheme.bodyMedium)
              else
                for (final x in d.sandhis)
                  Text(
                    l.dasaSandhiWarning(
                      n.planet(x.brideChange.lord),
                      date(x.brideChange.start, data.brideChart),
                      n.planet(x.groomChange.lord),
                      date(x.groomChange.start, data.groomChart),
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.bad,
                    ),
                  ),
              if (d.sameMahaDasa)
                Text(
                  l.sameDasaNote(n.planet(d.brideRunning.first.lord)),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.medium,
                  ),
                ),
              const SizedBox(height: Space.xs),
              Text(
                l.dasaPoruthamRule,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Uthamam / Madhyamam partner stars for one person.
class StarTableCard extends StatelessWidget {
  const StarTableCard({
    required this.title,
    required this.matches,
    required this.highlight,
    super.key,
  });

  final String title;
  final List<StarMatch> matches;

  /// The actual partner's star, highlighted.
  final int highlight;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    Widget group(StarGrade g, String label, Color color) {
      final list = matches.where((m) => m.grade == g).toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label (${list.length})',
            style: theme.textTheme.labelLarge?.copyWith(color: color),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final m in list)
                InfoChip(
                  label: rasisOfNakshatra(m.nakshatra).length > 1
                      ? '${n.nakshatras[m.nakshatra]} (${n.rasis[m.rasi]})'
                      : n.nakshatras[m.nakshatra],
                  icon: m.nakshatra == highlight ? Icons.favorite : null,
                  color: color,
                ),
            ],
          ),
          const SizedBox(height: Space.xs),
        ],
      );
    }

    return GlassCard(
      blur: false,
      padding: EdgeInsets.zero,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(title, style: theme.textTheme.titleSmall),
          childrenPadding: const EdgeInsets.fromLTRB(
            Space.md,
            0,
            Space.md,
            Space.sm,
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            group(StarGrade.uthamam, l.good, colors.good),
            group(StarGrade.madhyamam, l.medium, colors.medium),
            group(StarGrade.adhamam, l.bad, colors.bad),
          ],
        ),
      ),
    );
  }
}
