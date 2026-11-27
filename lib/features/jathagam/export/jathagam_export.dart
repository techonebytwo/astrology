import 'dart:io';
import 'dart:typed_data';

import 'package:jathagam/core/astro/dasa.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/data/content_repository.dart';
import 'package:jathagam/core/design/theme.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_view.dart';
import 'package:jathagam/features/jathagam/chart_labels.dart';
import 'package:jathagam/features/jathagam/export/offscreen.dart';
import 'package:jathagam/features/jathagam/export/share_card.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

String _safeName(String s) =>
    s.replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '_');

Future<File> _tempFile(String name) async {
  final dir = await getTemporaryDirectory();
  return File('${dir.path}/$name');
}

/// Renders the share card and opens the system share sheet.
Future<void> shareChartImage(
  BuildContext context,
  JathagamChart chart,
  ChartStyle style,
) async {
  try {
    final png = await renderWidgetToPng(
      context,
      ShareCard(chart: chart, style: style),
      logicalSize: ShareCard.size,
      pixelRatio: 2,
    );
    final file = await _tempFile('jathagam_${_safeName(chart.birth.name)}.png');
    await file.writeAsBytes(png);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path, mimeType: 'image/png')]),
    );
  } on Object catch (e, s) {
    AppLogger.instance?.error(e, s, 'shareChartImage');
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.errorTitle)));
    }
  }
}

/// A4 page in logical points.
const Size _a4 = Size(595, 842);

/// Builds a multi-page PDF. Every page is laid out with Flutter widgets and
/// rasterised at high resolution, because the `pdf` package cannot shape
/// Tamil script (vowel signs and conjuncts would render incorrectly). The
/// bundled Noto Tamil fonts are therefore baked into the page images.
Future<void> exportJathagamPdf(
  BuildContext context,
  JathagamChart chart,
  AstroContent content,
  ChartStyle style,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final errorText = context.l10n.errorTitle;
  try {
    // PDF pages always use the light, print-friendly theme.
    final printTheme = buildTheme(
      brightness: Brightness.light,
      tamil: context.isTamil,
    );
    final pages = <Widget>[
      _ChartsPage(chart: chart, style: style),
      _PlanetsPage(chart: chart),
      ..._dasaPages(chart),
      _PalanPage(chart: chart, content: content),
    ];
    final images = <Uint8List>[];
    for (final page in pages) {
      if (!context.mounted) return;
      images.add(
        await renderWidgetToPng(
          context,
          Theme(
            data: printTheme,
            child: _PageFrame(chart: chart, child: page),
          ),
          logicalSize: _a4,
          pixelRatio: 2.5,
        ),
      );
    }
    final doc = pw.Document(title: chart.birth.name, creator: 'Jathagam');
    for (final img in images) {
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (_) => pw.Image(pw.MemoryImage(img), fit: pw.BoxFit.fill),
        ),
      );
    }
    final bytes = await doc.save();
    final file = await _tempFile('jathagam_${_safeName(chart.birth.name)}.pdf');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path, mimeType: 'application/pdf')]),
    );
  } on Object catch (e, s) {
    AppLogger.instance?.error(e, s, 'exportJathagamPdf');
    messenger.showSnackBar(SnackBar(content: Text(errorText)));
  }
}

class _PageFrame extends StatelessWidget {
  const _PageFrame({required this.chart, required this.child});

  final JathagamChart chart;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l10n;
    return Container(
      width: _a4.width,
      height: _a4.height,
      color: const Color(0xFFFFFDF8),
      padding: const EdgeInsets.fromLTRB(36, 28, 36, 24),
      child: DefaultTextStyle(
        style: theme.textTheme.bodySmall!.copyWith(fontSize: 9.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  l.appTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const Spacer(),
                Text(chart.birth.name, style: theme.textTheme.labelLarge),
              ],
            ),
            Divider(color: theme.colorScheme.secondary, thickness: 1),
            Expanded(child: child),
            Divider(color: theme.colorScheme.secondary.withValues(alpha: 0.5)),
            Text(l.disclaimer, style: theme.textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _ChartsPage extends StatelessWidget {
  const _ChartsPage({required this.chart, required this.style});

  final JathagamChart chart;
  final ChartStyle style;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final b = chart.birth;
    final theme = Theme.of(context);
    final facts = <(String, String)>[
      (
        l.dateOfBirth,
        formatBirth(
          b.year,
          b.month,
          b.day,
          b.hour,
          b.minute,
          context.lang,
          timeUnknown: b.timeUnknown,
        ),
      ),
      (
        l.placeOfBirth,
        '${b.placeName} (${b.latitude.toStringAsFixed(3)}, ${b.longitude.toStringAsFixed(3)})',
      ),
      (
        l.timeZone,
        '${b.timeZone} · ${l.utcLabel(formatOffset(chart.utcOffset))}',
      ),
      (
        l.lagnam,
        '${n.rasis[chart.lagna.rasi]} ${formatDms(chart.lagna.degreeInRasi)}',
      ),
      (l.rasi, n.rasis[chart.moon.rasi]),
      (
        l.star,
        '${n.nakshatras[chart.moon.nakshatra]} · ${l.padamNote(chart.moon.padam)}',
      ),
      (l.ayanamsa, formatDms(chart.ayanamsaValue)),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(b.name, style: theme.textTheme.headlineSmall),
        const SizedBox(height: Space.xs),
        for (final (k, v) in facts)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 120,
                  child: Text(
                    k,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(child: Text(v)),
              ],
            ),
          ),
        const SizedBox(height: Space.md),
        for (final navamsa in [false, true]) ...[
          Center(
            child: SizedBox(
              width: 300,
              child: JathagamChartView(
                data: navamsa
                    ? ChartData.navamsa(chart)
                    : ChartData.raasi(chart),
                style: style,
                titleLines: chartTitle(context, chart, navamsa: navamsa),
                animate: false,
                zoomable: false,
              ),
            ),
          ),
          const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}

class _PlanetsPage extends StatelessWidget {
  const _PlanetsPage({required this.chart});

  final JathagamChart chart;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    TableRow row(List<String> cells, {bool header = false}) => TableRow(
      decoration: header
          ? BoxDecoration(color: theme.colorScheme.secondaryContainer)
          : null,
      children: [
        for (final c in cells)
          Padding(
            padding: const EdgeInsets.all(4),
            child: Text(
              c,
              style: header
                  ? const TextStyle(fontWeight: FontWeight.w700)
                  : null,
            ),
          ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.tabPlanets, style: theme.textTheme.titleLarge),
        const SizedBox(height: Space.xs),
        Table(
          border: TableBorder.all(color: theme.colorScheme.outline),
          columnWidths: const {
            0: FlexColumnWidth(1.3),
            4: FlexColumnWidth(1.6),
          },
          children: [
            row([l.planet, l.rasi, l.degree, l.star, l.status], header: true),
            row([
              l.lagnam,
              n.rasis[chart.lagna.rasi],
              formatDms(chart.lagna.degreeInRasi),
              '${n.nakshatras[chart.lagna.nakshatra]}-${chart.lagna.padam}',
              '',
            ]),
            for (final p in chart.planets)
              row([
                n.planet(p.planet),
                n.rasis[p.rasi],
                formatDms(p.degreeInRasi),
                '${n.nakshatras[p.nakshatra]}-${p.padam} (${n.planet(p.nakshatraLord)})',
                planetStatus(context, p).join(', '),
              ]),
          ],
        ),
        const SizedBox(height: Space.md),
        Text(l.tabBhava, style: theme.textTheme.titleLarge),
        const SizedBox(height: Space.xs),
        Table(
          border: TableBorder.all(color: theme.colorScheme.outline),
          children: [
            row(['#', l.rasi, l.lord, l.occupants], header: true),
            for (final b in chart.bhavas)
              row([
                '${b.number}',
                n.rasis[b.rasi],
                n.planet(b.lord),
                b.occupants.map(n.planet).join(', '),
              ]),
          ],
        ),
      ],
    );
  }
}

List<Widget> _dasaPages(JathagamChart chart) {
  // Maha dasas with their bhuktis; three per page keeps the text legible.
  final groups = <List<int>>[];
  for (var i = 0; i < chart.dasas.length; i += 3) {
    groups.add([for (var j = i; j < i + 3 && j < chart.dasas.length; j++) j]);
  }
  return [for (final g in groups) _DasaPage(chart: chart, indices: g)];
}

class _DasaPage extends StatelessWidget {
  const _DasaPage({required this.chart, required this.indices});

  final JathagamChart chart;
  final List<int> indices;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final zone = chart.birth.timeZone;
    final lang = context.lang;
    final now = DateTime.now().toUtc();
    final running = VimshottariDasa.runningAt(chart.dasas, now);
    String range(DateTime a, DateTime b) =>
        l.periodRange(formatDateAt(a, zone, lang), formatDateAt(b, zone, lang));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${l.tabDasa} — ${l.mahaDasa} / ${l.bhukti}',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: Space.xs),
        for (final i in indices) ...[
          Text(
            '${n.planet(chart.dasas[i].lord)} ${l.mahaDasa}: ${range(chart.dasas[i].start, chart.dasas[i].end)}',
            style: theme.textTheme.titleSmall?.copyWith(
              color: running.contains(chart.dasas[i])
                  ? theme.colorScheme.primary
                  : null,
            ),
          ),
          Wrap(
            children: [
              for (final b in chart.dasas[i].children)
                SizedBox(
                  width: 260,
                  child: Text(
                    '• ${n.planet(b.lord)}: ${range(b.start, b.end)}',
                    style: running.contains(b)
                        ? TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          )
                        : null,
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}

class _PalanPage extends StatelessWidget {
  const _PalanPage({required this.chart, required this.content});

  final JathagamChart chart;
  final AstroContent content;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final star = content.nakshatra[chart.moon.nakshatra];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.tabPalan, style: theme.textTheme.titleLarge),
        const SizedBox(height: Space.xs),
        Text(
          '${l.lagnaPalan}: ${n.rasis[chart.lagna.rasi]}',
          style: theme.textTheme.titleSmall,
        ),
        Text(content.lagna[chart.lagna.rasi]['text'] as String),
        const SizedBox(height: Space.sm),
        Text(
          '${l.rasiPalan}: ${n.rasis[chart.moon.rasi]}',
          style: theme.textTheme.titleSmall,
        ),
        Text(content.rasi[chart.moon.rasi]['text'] as String),
        const SizedBox(height: Space.sm),
        Text(
          '${l.nakshatraPalan}: ${n.nakshatras[chart.moon.nakshatra]}',
          style: theme.textTheme.titleSmall,
        ),
        Text(star['text'] as String),
        Text((star['padam'] as List)[chart.moon.padam - 1] as String),
        const SizedBox(height: Space.sm),
        Text(l.yogamsSection, style: theme.textTheme.titleSmall),
        for (final y in chart.yogams)
          Text(
            '• ${content.yogamName(y.id)}${y.cancelled ? ' — ${l.cancelledLabel}' : ''}',
          ),
      ],
    );
  }
}
