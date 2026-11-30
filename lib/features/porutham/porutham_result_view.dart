import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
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
  });

  final JathagamChart brideChart;
  final JathagamChart groomChart;
  final PoruthamResult result;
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
          child: PoruthamSummary(data: data, content: content, animate: false),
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
  });

  final PoruthamData data;
  final AstroContent content;
  final bool animate;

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
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(name, style: Theme.of(context).textTheme.titleSmall),
          ),
          const SizedBox(width: Space.xs),
          Flexible(
            flex: 2,
            child: InfoChip(label: label, color: color),
          ),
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
