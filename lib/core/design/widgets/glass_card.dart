import 'dart:ui';

import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Frosted glass surface: translucent fill, hairline border, backdrop blur.
class GlassCard extends StatelessWidget {
  const GlassCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(Space.md),
    this.onTap,
    this.blur = true,
    this.borderColor,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Backdrop blur is the expensive part; disable it for long lists.
  final bool blur;
  final Color? borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    Widget content = Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: Radii.cardRadius,
        child: Padding(padding: padding, child: child),
      ),
    );
    content = DecoratedBox(
      decoration: BoxDecoration(
        color: colors.glass,
        borderRadius: Radii.cardRadius,
        border: Border.all(color: borderColor ?? colors.glassBorder),
      ),
      child: content,
    );
    if (blur) {
      content = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: content,
      );
    }
    return Semantics(
      label: semanticLabel,
      container: semanticLabel != null,
      child: ClipRRect(borderRadius: Radii.cardRadius, child: content),
    );
  }
}
