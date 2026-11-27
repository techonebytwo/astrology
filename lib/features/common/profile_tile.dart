import 'package:jathagam/core/data/profile.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Circular avatar with the profile's initial.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.name, super.key, this.size = 48});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initial = name.trim().isEmpty ? '?' : name.trim().characters.first;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [scheme.primary, scheme.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          initial.toUpperCase(),
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: scheme.onPrimary),
        ),
      ),
    );
  }
}

/// Rasi / nakshatra chip text for a profile.
String profileStarLine(BuildContext context, Profile p) {
  final n = context.names;
  if (p.moonRasi == null || p.moonNakshatra == null) return '';
  return '${n.rasis[p.moonRasi!]} · ${n.nakshatras[p.moonNakshatra!]}';
}

/// Compact card used in the home carousel.
class ProfileCard extends StatelessWidget {
  const ProfileCard({required this.profile, required this.onTap, super.key});

  final Profile profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final star = profileStarLine(context, profile);
    return SizedBox(
      width: 168,
      child: GlassCard(
        blur: false,
        onTap: onTap,
        semanticLabel: '${profile.birth.name}. $star',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileAvatar(name: profile.birth.name),
            const SizedBox(height: Space.sm),
            Text(
              profile.birth.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Space.xs),
            if (star.isNotEmpty) InfoChip(label: star),
          ],
        ),
      ),
    );
  }
}

/// Full-width list tile for the profiles screen and pickers.
class ProfileListTile extends StatelessWidget {
  const ProfileListTile({
    required this.profile,
    required this.onTap,
    super.key,
    this.trailing,
  });

  final Profile profile;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final b = profile.birth;
    final star = profileStarLine(context, profile);
    return GlassCard(
      blur: false,
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.sm,
      ),
      onTap: onTap,
      child: Row(
        children: [
          ProfileAvatar(name: b.name, size: 44),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(b.name, style: Theme.of(context).textTheme.titleMedium),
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
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.of(context).textMuted),
                ),
                if (star.isNotEmpty)
                  Text(star, style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
