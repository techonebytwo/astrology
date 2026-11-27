import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/models/panchangam.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/common/city_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class PanchangamCard extends ConsumerWidget {
  const PanchangamCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(todayPanchangamProvider);
    final place = ref.watch(settingsProvider.select((s) => s.defaultPlace));
    final l = context.l10n;
    final theme = Theme.of(context);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l.todayPanchangam,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  final picked = await showCityPicker(context);
                  if (picked != null) {
                    await ref
                        .read(settingsProvider.notifier)
                        .update((s) => s.copyWith(defaultPlace: picked));
                  }
                },
                icon: const Icon(Icons.place_outlined, size: 18),
                label: Text(
                  place.label(tamil: context.isTamil).split(',').first,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xs),
          AnimatedSwitcher(
            duration: Motion.medium,
            child: async.when(
              loading: () => const Column(
                key: ValueKey('loading'),
                children: [
                  Shimmer(height: 18),
                  SizedBox(height: Space.xs),
                  Shimmer(height: 18, width: 220),
                  SizedBox(height: Space.xs),
                  Shimmer(height: 56),
                ],
              ),
              error: (e, _) => ErrorState(
                key: const ValueKey('error'),
                message: l.panchangamError,
                onRetry: () => ref.invalidate(todayPanchangamProvider),
              ),
              data: (p) => _Body(p: p, zone: place.timeZone),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.p, required this.zone});

  final Panchangam p;
  final String zone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final n = context.names;
    final lang = context.lang;
    String time(DateTime t) => formatTimeAt(t, zone, lang);
    String until(DateTime? t) => t == null ? '' : l.untilTime(time(t));
    String window(TimeWindow w) => '${time(w.start)} – ${time(w.end)}';

    return Column(
      key: const ValueKey('data'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Row(
          label: l.tithi,
          value: n.tithi(p.tithi.index),
          sub: until(p.tithi.endsAt),
        ),
        _Row(
          label: l.nakshatra,
          value: n.nakshatras[p.nakshatra.index],
          sub: until(p.nakshatra.endsAt),
        ),
        _Row(
          label: l.yogam,
          value: n.yogas[p.yogam.index],
          sub: until(p.yogam.endsAt),
        ),
        _Row(
          label: l.karanam,
          value: n.karanas[p.karanam.index],
          sub: until(p.karanam.endsAt),
        ),
        const SizedBox(height: Space.sm),
        Row(
          children: [
            Expanded(
              child: _Tile(
                icon: Icons.wb_twilight_rounded,
                label: l.sunrise,
                value: time(p.sunrise),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: _Tile(
                icon: Icons.nights_stay_outlined,
                label: l.sunset,
                value: time(p.sunset),
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        _RahuCountdown(p: p),
        const SizedBox(height: Space.sm),
        _Row(label: l.rahuKalam, value: window(p.rahuKalam)),
        _Row(label: l.yamagandam, value: window(p.yamagandam)),
        _Row(label: l.kuligai, value: window(p.kuligai)),
        _Row(label: l.nallaNeram, value: p.nallaNeram.map(window).join('\n')),
        _Row(label: l.abhijit, value: window(p.abhijit)),
        const SizedBox(height: Space.xs),
        Text(
          l.nallaNeramNote,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: AppColors.of(context).textMuted),
        ),
      ],
    );
  }
}

class _RahuCountdown extends ConsumerWidget {
  const _RahuCountdown({required this.p});

  final Panchangam p;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final now = (ref.watch(clockProvider).value ?? DateTime.now()).toUtc();
    final colors = AppColors.of(context);
    String dur(Duration d) {
      final m = d.inMinutes.clamp(0, 100000) + (d.inSeconds % 60 > 0 ? 1 : 0);
      return m >= 60 ? l.durationHm(m ~/ 60, m % 60) : l.durationM(m);
    }

    final String text;
    final Color color;
    if (now.isBefore(p.rahuKalam.start)) {
      text = l.rahuKalamIn(dur(p.rahuKalam.start.difference(now)));
      color = colors.medium;
    } else if (p.rahuKalam.contains(now)) {
      text = l.rahuKalamNow(dur(p.rahuKalam.end.difference(now)));
      color = colors.bad;
    } else {
      text = l.rahuKalamOver;
      color = colors.good;
    }
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.sm,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: Radii.buttonRadius,
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Icon(Icons.timer_outlined, color: color, size: 20),
            const SizedBox(width: Space.xs),
            Expanded(
              child: Text(text, style: Theme.of(context).textTheme.labelLarge),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.sub = ''});

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = AppColors.of(context).textMuted;
    return Semantics(
      label: '$label: $value $sub',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 112,
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(color: muted),
              ),
            ),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: value, style: theme.textTheme.titleSmall),
                    if (sub.isNotEmpty)
                      TextSpan(
                        text: '  $sub',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: muted,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(Space.sm),
      decoration: BoxDecoration(
        borderRadius: Radii.buttonRadius,
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: Space.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(value, style: theme.textTheme.titleMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
