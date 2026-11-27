import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham.dart';
import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/features/porutham/porutham_result_view.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Pick bride and groom → compute charts → show the ten poruthams.
class PoruthamScreen extends ConsumerStatefulWidget {
  const PoruthamScreen({super.key});

  @override
  ConsumerState<PoruthamScreen> createState() => _PoruthamScreenState();
}

class _PoruthamScreenState extends ConsumerState<PoruthamScreen> {
  Profile? _bride;
  Profile? _groom;
  bool _busy = false;
  String? _error;
  PoruthamData? _result;

  Future<Profile?> _pick() async {
    final l = context.l10n;
    final result = await showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => FractionallySizedBox(
        heightFactor: 0.8,
        child: Consumer(
          builder: (context, ref, _) {
            final profiles = ref.watch(profilesProvider);
            return Column(
              children: [
                Text(
                  l.selectProfile,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                ListTile(
                  leading: const Icon(Icons.person_add_alt),
                  title: Text(l.createProfile),
                  onTap: () => Navigator.pop(context, 'create'),
                ),
                const Divider(),
                Expanded(
                  child: profiles.when(
                    loading: () => const SkeletonList(),
                    error: (e, _) => const ErrorState(),
                    data: (list) => list.isEmpty
                        ? EmptyState(
                            title: l.noProfilesTitle,
                            body: l.noProfilesBody,
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(Space.md),
                            itemCount: list.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: Space.xs),
                            itemBuilder: (c, i) => ProfileListTile(
                              profile: list[i],
                              onTap: () => Navigator.pop(context, list[i]),
                            ),
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
    if (result == 'create' && mounted) {
      final id = await context.push<int>('${Routes.newProfile}?pick=1');
      if (id == null) return null;
      return await ref.read(profileRepositoryProvider).byId(id);
    }
    return result is Profile ? result : null;
  }

  Future<void> _match() async {
    final l = context.l10n;
    if (_bride == null || _groom == null) {
      setState(() => _error = l.needTwoProfiles);
      return;
    }
    if (_bride!.id == _groom!.id) {
      setState(() => _error = l.sameProfileError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final astro = ref.read(settingsProvider).astro;
      final engine = ref.read(astroEngineProvider);
      final charts = await Future.wait([
        engine.chart(_bride!.birth, astro),
        engine.chart(_groom!.birth, astro),
      ]);
      PoruthamPartner partner(JathagamChart c) =>
          PoruthamPartner(nakshatra: c.moon.nakshatra, rasi: c.moon.rasi);
      final result = matchPorutham(
        bride: partner(charts[0]),
        groom: partner(charts[1]),
      );
      if (!mounted) return;
      setState(() {
        _result = PoruthamData(
          brideChart: charts[0],
          groomChart: charts[1],
          result: result,
        );
        _busy = false;
      });
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'porutham');
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.errorTitle;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final result = _result;
    return PageScaffold(
      appBar: AppBar(
        title: Text(result == null ? l.poruthamTitle : l.poruthamResult),
      ),
      body: result != null
          ? PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop) setState(() => _result = null);
              },
              child: PoruthamResultView(data: result),
            )
          : ListView(
              padding: const EdgeInsets.all(Space.md),
              children: [
                _Slot(
                  label: l.chooseBride,
                  icon: Icons.face_3_outlined,
                  profile: _bride,
                  onTap: () async {
                    final p = await _pick();
                    if (p != null) setState(() => _bride = p);
                  },
                ),
                const SizedBox(height: Space.sm),
                Center(
                  child: Icon(
                    Icons.favorite,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: Space.sm),
                _Slot(
                  label: l.chooseGroom,
                  icon: Icons.face_outlined,
                  profile: _groom,
                  onTap: () async {
                    final p = await _pick();
                    if (p != null) setState(() => _groom = p);
                  },
                ),
                if (_error != null) ...[
                  const SizedBox(height: Space.sm),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: Space.lg),
                FilledButton.icon(
                  onPressed: _busy ? null : _match,
                  icon: _busy
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.auto_awesome),
                  label: Text(l.matchNow),
                ),
                const SizedBox(height: Space.md),
                Text(
                  l.poruthamDisclaimer,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.of(context).textMuted),
                ),
              ],
            ),
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({
    required this.label,
    required this.icon,
    required this.profile,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Profile? profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = profile;
    return GlassCard(
      onTap: onTap,
      semanticLabel: '$label: ${p?.birth.name ?? context.l10n.selectProfile}',
      child: ExcludeSemantics(
        child: Row(
          children: [
            if (p == null)
              CircleAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primary.withValues(
                  alpha: 0.15,
                ),
                child: Icon(icon, color: theme.colorScheme.primary),
              )
            else
              ProfileAvatar(name: p.birth.name),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    p?.birth.name ?? context.l10n.selectProfile,
                    style: theme.textTheme.titleMedium,
                  ),
                  if (p != null)
                    Text(
                      profileStarLine(context, p),
                      style: theme.textTheme.bodySmall,
                    ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
