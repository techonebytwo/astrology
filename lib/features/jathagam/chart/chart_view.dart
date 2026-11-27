import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/features/jathagam/chart/chart_data.dart';
import 'package:jathagam/features/jathagam/chart/chart_layouts.dart';
import 'package:jathagam/features/jathagam/chart/chart_painter.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Square, pinch-zoomable chart. Planets animate into their houses one by
/// one when first shown (unless reduce-motion is on). Tapping a house calls
/// [onRasiTap].
class JathagamChartView extends StatefulWidget {
  const JathagamChartView({
    required this.data,
    required this.style,
    required this.titleLines,
    super.key,
    this.onRasiTap,
    this.animate = true,
    this.zoomable = true,
  });

  final ChartData data;
  final ChartStyle style;
  final List<String> titleLines;
  final ValueChanged<int>? onRasiTap;
  final bool animate;
  final bool zoomable;

  @override
  State<JathagamChartView> createState() => _JathagamChartViewState();
}

class _JathagamChartViewState extends State<JathagamChartView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  int? _selected;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.animate || Motion.reduced(context)) {
      _c.value = 1;
    } else if (_c.value == 0 && !_c.isAnimating) {
      _c.forward();
    }
  }

  @override
  void didUpdateWidget(JathagamChartView old) {
    super.didUpdateWidget(old);
    if (old.style != widget.style &&
        widget.animate &&
        !Motion.reduced(context)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  ChartStyleSpec _spec(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final names = context.names;
    final l = context.l10n;
    return ChartStyleSpec(
      line: colors.chartLine,
      glow: colors.chartGlow,
      text: theme.colorScheme.onSurface,
      muted: colors.textMuted,
      accent: theme.colorScheme.primary,
      textStyle: theme.textTheme.bodyMedium!,
      planetAbbr: names.planetAbbr,
      lagnaAbbr: names.lagnaAbbr,
      retroMark: names.retroMark,
      rasiNames: names.rasis,
      cellLabel: l.chartCellLabel,
      emptyCellLabel: l.chartCellEmpty,
    );
  }

  void _handleTap(Offset local, Size size) {
    final regions = ChartLayouts.regions(
      widget.style,
      size,
      widget.data.lagnaRasi,
    );
    for (final r in regions) {
      if (r.path.contains(local)) {
        setState(() => _selected = r.rasi);
        widget.onRasiTap?.call(r.rasi);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final spec = _spec(context);
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size.square(constraints.maxWidth);
          Widget chart = GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => _handleTap(d.localPosition, size),
            child: CustomPaint(
              size: size,
              painter: JathagamChartPainter(
                style: widget.style,
                data: widget.data,
                spec: spec,
                titleLines: widget.titleLines,
                progress: _c,
                selectedRasi: _selected,
              ),
            ),
          );
          if (widget.zoomable) {
            chart = InteractiveViewer(maxScale: 3, child: chart);
          }
          return RepaintBoundary(child: chart);
        },
      ),
    );
  }
}
