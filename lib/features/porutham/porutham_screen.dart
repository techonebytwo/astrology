import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/porutham_result.dart';
import 'package:jathagam/core/astro/porutham.dart';
import 'package:jathagam/core/astro/porutham_extra.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/features/porutham/porutham_result_view.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Pick bride and groom (saved profiles or details entered without saving)
/// → compute charts → show all poruthams.
class PoruthamScreen extends ConsumerStatefulWidget {
  const PoruthamScreen({super.key});

  @override
  ConsumerState<PoruthamScreen> createState() => _PoruthamScreenState();
}

class _PoruthamScreenState extends ConsumerState<PoruthamScreen> {
  BirthData? _bride;
  BirthData? _groom;
  bool _busy = false;
  String? _error;
  PoruthamData? _result;

  Future<BirthData?> _pick() async {
    final l = context.l10n;
    final choice = await showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => FractionallySizedBox(
        heightFactor: 0.85,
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
                  leading: const Icon(Icons.edit_note),
                  title: Text(l.enterWithoutSaving),
                  subtitle: Text(l.enterWithoutSavingBody),
                  onTap: () => Navigator.pop(context, 'temp'),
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
                              onTap: () =>
                                  Navigator.pop(context, list[i].birth),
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
    if (!mounted) return null;
    if (choice == 'temp') {
      return await context.push<BirthData>('${Routes.newProfile}?pick=temp');
    }
    if (choice == 'create') {
      final id = await context.push<int>('${Routes.newProfile}?pick=1');
      if (id == null) return null;
      return (await ref.read(profileRepositoryProvider).byId(id))?.birth;
    }
    return choice is BirthData ? choice : null;
  }

  Future<void> _match() async {
    final l = context.l10n;
    if (_bride == null || _groom == null) {
      setState(() => _error = l.needTwoProfiles);
      return;
    }
    if (_bride == _groom) {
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
        engine.chart(_bride!, astro),
        engine.chart(_groom!, astro),
      ]);
      PoruthamPartner partner(JathagamChart c) =>
          PoruthamPartner(nakshatra: c.moon.nakshatra, rasi: c.moon.rasi);
      final b = charts[0];
      final g = charts[1];
      final result = matchPorutham(bride: partner(b), groom: partner(g));
      if (!mounted) return;
      setState(() {
        _result = PoruthamData(
          brideChart: b,
          groomChart: g,
          result: result,
          dasa: dasaPorutham(
            bride: b.dasas,
            groom: g.dasas,
            reference: DateTime.now().toUtc(),
          ),
          brideStars: nakshatraPoruthamTable(
            nakshatra: b.moon.nakshatra,
            rasi: b.moon.rasi,
          ),
          groomStars: nakshatraPoruthamTable(
            nakshatra: g.moon.nakshatra,
            rasi: g.moon.rasi,
            forGroom: true,
          ),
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
                  birth: _bride,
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
                  birth: _groom,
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
    required this.birth,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final BirthData? birth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final b = birth;
    final l = context.l10n;
    return GlassCard(
      onTap: onTap,
      semanticLabel: '$label: ${b?.name ?? l.selectProfile}',
      child: ExcludeSemantics(
        child: Row(
          children: [
            if (b == null)
              CircleAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primary.withValues(
                  alpha: 0.15,
                ),
                child: Icon(icon, color: theme.colorScheme.primary),
              )
            else
              ProfileAvatar(name: b.name),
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
                    b?.name ?? l.selectProfile,
                    style: theme.textTheme.titleMedium,
                  ),
                  if (b != null)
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
