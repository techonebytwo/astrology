import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/features/jathagam/export/jathagam_export.dart';
import 'package:jathagam/features/jathagam/tabs/bhava_tab.dart';
import 'package:jathagam/features/jathagam/tabs/charts_tab.dart';
import 'package:jathagam/features/jathagam/tabs/dasa_tab.dart';
import 'package:jathagam/features/jathagam/tabs/palan_tab.dart';
import 'package:jathagam/features/jathagam/tabs/planets_tab.dart';
import 'package:jathagam/features/jathagam/tabs/yogam_tab.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

enum _Action { fullView, shareImage, exportPdf, save, edit, delete }

class JathagamScreen extends ConsumerWidget {
  const JathagamScreen({required this.profileId, super.key});

  final int profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final profile = ref.watch(profileProvider(profileId));
    return profile.when(
      loading: () => PageScaffold(appBar: AppBar(), body: const SkeletonList()),
      error: (e, _) => PageScaffold(
        appBar: AppBar(),
        body: ErrorState(
          onRetry: () => ref.invalidate(profileProvider(profileId)),
        ),
      ),
      data: (p) {
        if (p == null) {
          return PageScaffold(
            appBar: AppBar(),
            body: Center(
              child: EmptyState(
                icon: Icons.person_off_outlined,
                title: l.profileNotFound,
                body: '',
              ),
            ),
          );
        }
        final chart = ref.watch(chartProvider(p.birth));
        return chart.when(
          loading: () => PageScaffold(
            appBar: AppBar(title: Text(p.birth.name)),
            body: SkeletonList(label: l.calculating),
          ),
          error: (e, _) => PageScaffold(
            appBar: AppBar(title: Text(p.birth.name)),
            body: ErrorState(
              onRetry: () => ref.invalidate(chartProvider(p.birth)),
            ),
          ),
          data: (c) => _Detail(profile: p, chart: c),
        );
      },
    );
  }
}

/// Shows a Jathagam for birth details that are not saved anywhere.
class JathagamViewScreen extends ConsumerWidget {
  const JathagamViewScreen({required this.birth, super.key});

  final BirthData birth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return ref
        .watch(chartProvider(birth))
        .when(
          loading: () => PageScaffold(
            appBar: AppBar(title: Text(birth.name)),
            body: SkeletonList(label: l.calculating),
          ),
          error: (e, _) => PageScaffold(
            appBar: AppBar(title: Text(birth.name)),
            body: ErrorState(
              onRetry: () => ref.invalidate(chartProvider(birth)),
            ),
          ),
          data: (c) => _Detail(profile: null, chart: c),
        );
  }
}

class _Detail extends ConsumerWidget {
  const _Detail({required this.profile, required this.chart});

  /// Null when the Jathagam is shown without being saved.
  final Profile? profile;
  final JathagamChart chart;

  Future<void> _onAction(BuildContext context, WidgetRef ref, _Action a) async {
    final l = context.l10n;
    switch (a) {
      case _Action.shareImage:
        await shareChartImage(
          context,
          chart,
          ref.read(settingsProvider).chartStyle,
        );
      case _Action.exportPdf:
        final content = await ref.read(contentProvider.future);
        if (context.mounted) {
          await exportJathagamPdf(
            context,
            chart,
            content,
            ref.read(settingsProvider).chartStyle,
          );
        }
      case _Action.fullView:
        await context.push(Routes.fullReport, extra: chart.birth);
      case _Action.save:
        await ref.read(profileRepositoryProvider).create(chart.birth, (
          moonRasi: chart.moon.rasi,
          moonNakshatra: chart.moon.nakshatra,
          lagnaRasi: chart.lagna.rasi,
        ));
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l.profileSaved)));
          context.pop();
        }
      case _Action.edit:
        await context.push(Routes.editProfile(profile!.id));
      case _Action.delete:
        final ok = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l.deleteProfileTitle),
            content: Text(l.deleteProfileBody(chart.birth.name)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(c).colorScheme.error,
                  foregroundColor: Theme.of(c).colorScheme.onError,
                ),
                onPressed: () => Navigator.pop(c, true),
                child: Text(l.delete),
              ),
            ],
          ),
        );
        if (ok ?? false) {
          await ref.read(profileRepositoryProvider).delete(profile!.id);
          if (context.mounted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l.profileDeleted)));
            context.pop();
          }
        }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final theme = Theme.of(context);
    final b = chart.birth;
    final saved = profile != null;
    final tabs = [
      l.tabCharts,
      l.tabPlanets,
      l.tabDasa,
      l.tabYogam,
      l.tabBhava,
      l.tabPalan,
    ];
    return DefaultTabController(
      length: tabs.length,
      child: PageScaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, inner) => [
            SliverAppBar(
              pinned: true,
              expandedHeight:
                  200 + 44 * MediaQuery.textScalerOf(context).scale(1),
              title: Text(b.name),
              actions: [
                if (!saved)
                  IconButton(
                    tooltip: l.save,
                    onPressed: () => _onAction(context, ref, _Action.save),
                    icon: const Icon(Icons.bookmark_add_outlined),
                  ),
                IconButton(
                  tooltip: l.fullView,
                  onPressed: () => _onAction(context, ref, _Action.fullView),
                  icon: const Icon(Icons.article_outlined),
                ),
                IconButton(
                  tooltip: l.shareImage,
                  onPressed: () => _onAction(context, ref, _Action.shareImage),
                  icon: const Icon(Icons.ios_share),
                ),
                PopupMenuButton<_Action>(
                  tooltip: l.moreActions,
                  onSelected: (a) => _onAction(context, ref, a),
                  itemBuilder: (c) => [
                    PopupMenuItem(
                      value: _Action.exportPdf,
                      child: Text(l.exportPdf),
                    ),
                    if (saved)
                      PopupMenuItem(value: _Action.edit, child: Text(l.edit)),
                    if (saved)
                      PopupMenuItem(
                        value: _Action.delete,
                        child: Text(l.delete),
                      ),
                  ],
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.md,
                      56,
                      Space.md,
                      56,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ProfileAvatar(name: b.name, size: 52),
                            const SizedBox(width: Space.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    formatBirth(
                                      b.year,
                                      b.month,
                                      b.day,
                                      b.hour,
                                      b.minute,
                                      context.lang,
                                      timeUnknown: b.timeUnknown,
                                    ),
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  Text(
                                    '${b.placeName} · ${l.utcLabel(formatOffset(chart.utcOffset))}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: AppColors.of(context).textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.sm),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            spacing: Space.xs,
                            children: [
                              InfoChip(
                                icon: Icons.brightness_3_outlined,
                                label: '${l.rasi}: ${n.rasis[chart.moon.rasi]}',
                              ),
                              InfoChip(
                                icon: Icons.star_outline,
                                label:
                                    '${n.nakshatras[chart.moon.nakshatra]} · ${l.padamNote(chart.moon.padam)}',
                              ),
                              InfoChip(
                                icon: Icons.north_east,
                                label:
                                    '${l.lagnam}: ${n.rasis[chart.lagna.rasi]}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              bottom: TabBar(
                isScrollable: true,
                tabs: [for (final t in tabs) Tab(text: t)],
              ),
            ),
          ],
          body: Column(
            children: [
              if (b.timeUnknown)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(
                    Space.md,
                    Space.xs,
                    Space.md,
                    0,
                  ),
                  padding: const EdgeInsets.all(Space.sm),
                  decoration: BoxDecoration(
                    color: AppColors.of(context).medium.withValues(alpha: 0.12),
                    borderRadius: Radii.buttonRadius,
                  ),
                  child: Text(
                    l.timeUnknownBanner,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    ChartsTab(chart: chart),
                    PlanetsTab(chart: chart),
                    DasaTab(chart: chart),
                    YogamTab(chart: chart),
                    BhavaTab(chart: chart),
                    PalanTab(chart: chart),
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
