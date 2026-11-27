import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/common/profile_tile.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ProfilesScreen extends ConsumerWidget {
  const ProfilesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final profiles = ref.watch(profilesProvider);
    return PageScaffold(
      showBannerAd: true,
      appBar: AppBar(title: Text(l.allProfiles)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.newProfile),
        icon: const Icon(Icons.add),
        label: Text(l.newJathagam),
      ),
      body: profiles.when(
        loading: () => const SkeletonList(),
        error: (e, _) =>
            ErrorState(onRetry: () => ref.invalidate(profilesProvider)),
        data: (list) => list.isEmpty
            ? Center(
                child: EmptyState(
                  icon: Icons.person_add_alt_1_outlined,
                  title: l.noProfilesTitle,
                  body: l.noProfilesBody,
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.xs,
                  Space.md,
                  96,
                ),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: Space.sm),
                itemBuilder: (context, i) => ProfileListTile(
                  profile: list[i],
                  onTap: () => context.push(Routes.jathagam(list[i].id)),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
      ),
    );
  }
}
