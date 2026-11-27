import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/l10n/gen/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Shimmering placeholder block for loading skeletons.
class Shimmer extends StatefulWidget {
  const Shimmer({super.key, this.height = 16, this.width, this.radius = 12});

  final double height;
  final double? width;
  final double radius;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final base = colors.glassBorder;
    final highlight = colors.glass.withValues(alpha: 0.35);
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-1 + 3 * _c.value - 1, 0),
              end: Alignment(-1 + 3 * _c.value, 0),
              colors: [base, highlight, base],
            ),
          ),
        ),
      ),
    );
  }
}

/// Generic loading skeleton: a few shimmering lines.
class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.lines = 6, this.label});

  final int lines;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label ?? AppLocalizations.of(context).loading,
    liveRegion: true,
    child: Padding(
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < lines; i++) ...[
            Shimmer(height: i == 0 ? 120 : 18, width: i.isOdd ? 220 : null),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    ),
  );
}

/// Friendly empty state with an optional action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.body,
    super.key,
    this.icon = Icons.auto_awesome_outlined,
    this.action,
  });

  final String title;
  final String body;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: theme.colorScheme.primary),
          const SizedBox(height: Space.sm),
          Text(
            title,
            style: theme.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Space.xs),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.of(context).textMuted,
            ),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[const SizedBox(height: Space.md), action!],
        ],
      ),
    );
  }
}

/// Error state with retry.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, this.onRetry, this.message});

  final VoidCallback? onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return EmptyState(
      icon: Icons.error_outline,
      title: l.errorTitle,
      body: message ?? l.errorBody,
      action: onRetry == null
          ? null
          : OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l.retry),
            ),
    );
  }
}
