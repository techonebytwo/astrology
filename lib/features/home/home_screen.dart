import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:jathagam/core/design/widgets/kolam_divider.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/features/home/panchangam_card.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final reduce = Motion.reduced(context);
    Widget enter(Widget w, int i) => reduce
        ? w
        : w
              .animate(delay: (60 * i).ms)
              .fadeIn(duration: Motion.medium, curve: Motion.curve)
              .slideY(
                begin: 0.06,
                end: 0,
                duration: Motion.medium,
                curve: Motion.curve,
              );

    return PageScaffold(
      showBannerAd: true,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                Space.md,
                Space.md,
                Space.md,
                0,
              ),
              sliver: SliverList.list(
                children: [
                  enter(const _Header(), 0),
                  const SizedBox(height: Space.md),
                  enter(const PanchangamCard(), 1),
                  const SizedBox(height: Space.md),
                  enter(
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => context.push(Routes.newProfile),
                            icon: const Icon(Icons.add_rounded),
                            label: Text(
                              l.newJathagam,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(width: Space.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => context.push(Routes.porutham),
                            icon: const Icon(Icons.favorite_border_rounded),
                            label: Text(
                              l.poruthamCheck,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                    2,
                  ),
                  const SizedBox(height: Space.sm),
                  enter(
                    Wrap(
                      spacing: Space.xs,
                      runSpacing: Space.xs,
                      children: [
                        ActionChip(
                          avatar: const Icon(
                            Icons.visibility_outlined,
                            size: 18,
                          ),
                          label: Text(l.quickJathagam),
                          onPressed: () =>
                              context.push('${Routes.newProfile}?mode=view'),
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.blur_circular, size: 18),
                          label: Text(l.prasannam),
                          onPressed: () => context.push(Routes.prasna),
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.pin_outlined, size: 18),
                          label: Text(l.kpPrasannam),
                          onPressed: () => context.push(Routes.kp),
                        ),
                      ],
                    ),
                    3,
                  ),
                  const SizedBox(height: Space.sm),
                  const KolamDivider(),
                  SectionHeader(
                    l.myProfiles,
                    trailing: TextButton(
                      onPressed: () => context.push(Routes.profiles),
                      child: Text(l.seeAll),
                    ),
                  ),
                ],
              ),
            ),
            const SliverToBoxAdapter(child: _ProfilesCarousel()),
            const SliverPadding(padding: EdgeInsets.only(bottom: Space.xl)),
          ],
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final place = ref.watch(settingsProvider.select((s) => s.defaultPlace));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final hour = toZoneWallClock(place.timeZone, now.toUtc()).hour;
    final greeting = hour < 12
        ? l.greetingMorning
        : hour < 17
        ? l.greetingAfternoon
        : l.greetingEvening;
    final panchangam = ref.watch(todayPanchangamProvider).value;
    final names = context.names;
    String? tamilDate;
    if (panchangam != null) {
      final t = panchangam.tamilDate;
      tamilDate =
          '${names.weekday(panchangam.weekday)} · ${l.tamilDate(names.tamilMonths[t.month], t.day, l.tamilYearLabel(names.tamilYears[t.yearIndex]))}';
    }
    return Row(
      children: [
        const AppLogo(size: 44),
        const SizedBox(width: Space.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: theme.textTheme.headlineSmall),
              AnimatedSwitcher(
                duration: Motion.fast,
                child: tamilDate == null
                    ? const Shimmer(height: 14, width: 160)
                    : Text(
                        tamilDate,
                        key: ValueKey(tamilDate),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.of(context).textMuted,
                        ),
                      ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: l.settings,
          onPressed: () => context.push(Routes.settings),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _ProfilesCarousel extends ConsumerWidget {
  const _ProfilesCarousel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final profiles = ref.watch(profilesProvider);
    // Grows with the user's text size so cards never clip (up to 1.3×).
    final height = 112 + 56 * MediaQuery.textScalerOf(context).scale(1);
    Widget strip(Widget list) => SizedBox(height: height, child: list);
    return profiles.when(
      loading: () => strip(
        ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Space.md),
          itemCount: 3,
          separatorBuilder: (_, _) => const SizedBox(width: Space.sm),
          itemBuilder: (_, _) =>
              const Shimmer(width: 168, height: 160, radius: Radii.card),
        ),
      ),
      error: (e, _) =>
          ErrorState(onRetry: () => ref.invalidate(profilesProvider)),
      data: (list) {
        if (list.isEmpty) {
          return EmptyState(
            icon: Icons.person_add_alt_1_outlined,
            title: l.noProfilesTitle,
            body: l.noProfilesBody,
          );
        }
        return strip(
          ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            itemCount: list.length,
            separatorBuilder: (_, _) => const SizedBox(width: Space.sm),
            itemBuilder: (context, i) => ProfileCard(
              profile: list[i],
              onTap: () => context.push(Routes.jathagam(list[i].id)),
            ),
          ),
        );
      },
    );
  }
}
