import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/ads/ads.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/features/common/city_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<T?> _choose<T>(
    BuildContext context,
    String title,
    T current,
    List<(T, String)> options,
  ) => showModalBottomSheet<T>(
    context: context,
    builder: (c) => SafeArea(
      child: RadioGroup<T>(
        groupValue: current,
        onChanged: (v) => Navigator.pop(c, v),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(c).textTheme.titleLarge),
            for (final (value, label) in options)
              RadioListTile<T>(value: value, title: Text(label)),
          ],
        ),
      ),
    ),
  );

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    try {
      final json = await ref.read(profileRepositoryProvider).exportJson();
      final dir = await getTemporaryDirectory();
      final stamp = DateTime.now().toIso8601String().substring(0, 10);
      final file = File('${dir.path}/jathagam_backup_$stamp.json');
      await file.writeAsString(json);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path, mimeType: 'application/json')]),
      );
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'export backup');
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.errorTitle)));
      }
    }
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );
      if (picked.isEmpty) return;
      final file = picked.single;
      final bytes = await file.xFile.readAsBytes();
      final added = await ref
          .read(profileRepositoryProvider)
          .importJson(utf8.decode(bytes));
      messenger.showSnackBar(SnackBar(content: Text(l.importedCount(added))));
    } on FormatException {
      messenger.showSnackBar(SnackBar(content: Text(l.importFailed)));
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'import backup');
      messenger.showSnackBar(SnackBar(content: Text(l.importFailed)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    final themeLabel = switch (s.themeMode) {
      AppThemeMode.system => l.themeSystem,
      AppThemeMode.dark => l.themeDark,
      AppThemeMode.light => l.themeLight,
    };
    final styleLabel = switch (s.chartStyle) {
      ChartStyle.south => l.southIndian,
      ChartStyle.north => l.northIndian,
      ChartStyle.east => l.eastIndian,
    };
    final ayanamsaLabel = switch (s.astro.ayanamsa) {
      Ayanamsa.lahiri => l.ayanamsaLahiri,
      Ayanamsa.raman => l.ayanamsaRaman,
      Ayanamsa.kp => l.ayanamsaKp,
    };

    Widget group(String title, List<Widget> tiles) => Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title),
          GlassCard(
            blur: false,
            padding: const EdgeInsets.symmetric(vertical: Space.xxs),
            child: Column(children: tiles),
          ),
        ],
      ),
    );

    return PageScaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          group(l.appearance, [
            ListTile(
              leading: const Icon(Icons.translate),
              title: Text(l.language),
              subtitle: Text(s.languageCode == 'ta' ? l.tamil : l.english),
              onTap: () async {
                final v = await _choose(context, l.language, s.languageCode, [
                  ('ta', l.tamil),
                  ('en', l.english),
                ]);
                if (v != null) {
                  await notifier.update((x) => x.copyWith(languageCode: v));
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.contrast),
              title: Text(l.theme),
              subtitle: Text(themeLabel),
              onTap: () async {
                final v = await _choose(context, l.theme, s.themeMode, [
                  (AppThemeMode.system, l.themeSystem),
                  (AppThemeMode.dark, l.themeDark),
                  (AppThemeMode.light, l.themeLight),
                ]);
                if (v != null) {
                  await notifier.update((x) => x.copyWith(themeMode: v));
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.grid_view),
              title: Text(l.chartStyle),
              subtitle: Text(styleLabel),
              onTap: () async {
                final v = await _choose(context, l.chartStyle, s.chartStyle, [
                  (ChartStyle.south, l.southIndian),
                  (ChartStyle.north, l.northIndian),
                  (ChartStyle.east, l.eastIndian),
                ]);
                if (v != null) {
                  await notifier.update((x) => x.copyWith(chartStyle: v));
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.place_outlined),
              title: Text(l.defaultCity),
              subtitle: Text(s.defaultPlace.label(tamil: context.isTamil)),
              onTap: () async {
                final p = await showCityPicker(context);
                if (p != null) {
                  await notifier.update((x) => x.copyWith(defaultPlace: p));
                }
              },
            ),
          ]),
          group(l.calculation, [
            ListTile(
              leading: const Icon(Icons.public),
              title: Text(l.ayanamsa),
              subtitle: Text(ayanamsaLabel),
              onTap: () async {
                final v = await _choose(context, l.ayanamsa, s.astro.ayanamsa, [
                  (Ayanamsa.lahiri, l.ayanamsaLahiri),
                  (Ayanamsa.raman, l.ayanamsaRaman),
                  (Ayanamsa.kp, l.ayanamsaKp),
                ]);
                if (v != null) {
                  await notifier.update(
                    (x) => x.copyWith(astro: x.astro.copyWith(ayanamsa: v)),
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.change_circle_outlined),
              title: Text(l.nodeType),
              subtitle: Text(
                s.astro.nodeType == NodeType.mean ? l.meanNode : l.trueNode,
              ),
              onTap: () async {
                final v = await _choose(context, l.nodeType, s.astro.nodeType, [
                  (NodeType.mean, l.meanNode),
                  (NodeType.trueNode, l.trueNode),
                ]);
                if (v != null) {
                  await notifier.update(
                    (x) => x.copyWith(astro: x.astro.copyWith(nodeType: v)),
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.timelapse),
              title: Text(l.dasaYear),
              subtitle: Text(
                s.astro.dasaYearLength == DasaYearLength.julian
                    ? l.days365
                    : l.days360,
              ),
              onTap: () async {
                final v = await _choose(
                  context,
                  l.dasaYear,
                  s.astro.dasaYearLength,
                  [
                    (DasaYearLength.julian, l.days365),
                    (DasaYearLength.savana, l.days360),
                  ],
                );
                if (v != null) {
                  await notifier.update(
                    (x) =>
                        x.copyWith(astro: x.astro.copyWith(dasaYearLength: v)),
                  );
                }
              },
            ),
          ]),
          group(l.dataSection, [
            ListTile(
              leading: const Icon(Icons.upload_file),
              title: Text(l.exportBackup),
              subtitle: Text(l.exportBackupBody),
              onTap: () => _export(context, ref),
            ),
            ListTile(
              leading: const Icon(Icons.download),
              title: Text(l.importBackup),
              subtitle: Text(l.importBackupBody),
              onTap: () => _import(context, ref),
            ),
          ]),
          group(l.about, [
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l.about),
              onTap: () => context.push(Routes.about),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: Text(l.privacyPolicy),
              onTap: () => context.push(Routes.privacy),
            ),
            if (adsEnabled)
              ListTile(
                leading: const Icon(Icons.ads_click),
                title: Text(l.adsPrivacy),
                onTap: AdsConsent.showPrivacyOptions,
              ),
            ListTile(
              leading: const Icon(Icons.star_outline),
              title: Text(l.rateApp),
              onTap: () =>
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(l.rateAppBody))),
            ),
          ]),
        ],
      ),
    );
  }
}
