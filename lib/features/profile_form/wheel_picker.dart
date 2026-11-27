import 'dart:async';

import 'package:flutter/services.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:material_ui/material_ui.dart';

/// A themed scroll wheel (used for date and time selection).
class WheelPicker extends StatefulWidget {
  const WheelPicker({
    required this.itemCount,
    required this.itemLabel,
    required this.selected,
    required this.onChanged,
    required this.semanticLabel,
    super.key,
    this.width = 72,
    this.looping = false,
  });

  final int itemCount;
  final String Function(int index) itemLabel;
  final int selected;
  final ValueChanged<int> onChanged;
  final String semanticLabel;
  final double width;
  final bool looping;

  @override
  State<WheelPicker> createState() => _WheelPickerState();
}

class _WheelPickerState extends State<WheelPicker> {
  late FixedExtentScrollController _c = FixedExtentScrollController(
    initialItem: widget.selected,
  );

  @override
  void didUpdateWidget(WheelPicker old) {
    super.didUpdateWidget(old);
    if (widget.selected >= widget.itemCount) return;
    if (_c.hasClients &&
        _c.selectedItem % widget.itemCount != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _c.hasClients) _c.jumpToItem(widget.selected);
      });
    }
    if (old.itemCount != widget.itemCount && !_c.hasClients) {
      _c.dispose();
      _c = FixedExtentScrollController(initialItem: widget.selected);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    return Semantics(
      label: widget.semanticLabel,
      value: widget.itemLabel(widget.selected.clamp(0, widget.itemCount - 1)),
      increasedValue: widget.selected + 1 < widget.itemCount
          ? widget.itemLabel(widget.selected + 1)
          : null,
      decreasedValue: widget.selected > 0
          ? widget.itemLabel(widget.selected - 1)
          : null,
      onIncrease: widget.selected + 1 < widget.itemCount
          ? () => widget.onChanged(widget.selected + 1)
          : null,
      onDecrease: widget.selected > 0
          ? () => widget.onChanged(widget.selected - 1)
          : null,
      child: SizedBox(
        width: widget.width,
        height: 168,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: Radii.buttonRadius,
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.35),
                ),
              ),
            ),
            ExcludeSemantics(
              child: ListWheelScrollView.useDelegate(
                controller: _c,
                itemExtent: 44,
                diameterRatio: 1.6,
                physics: const FixedExtentScrollPhysics(),
                onSelectedItemChanged: (i) {
                  unawaited(HapticFeedback.selectionClick());
                  widget.onChanged(i % widget.itemCount);
                },
                childDelegate: widget.looping
                    ? ListWheelChildLoopingListDelegate(
                        children: [
                          for (var i = 0; i < widget.itemCount; i++)
                            _label(i, theme, colors),
                        ],
                      )
                    : ListWheelChildBuilderDelegate(
                        childCount: widget.itemCount,
                        builder: (context, i) => _label(i, theme, colors),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(int i, ThemeData theme, AppColors colors) => Center(
    child: Text(
      widget.itemLabel(i),
      maxLines: 1,
      overflow: TextOverflow.fade,
      style: theme.textTheme.titleMedium?.copyWith(
        color: i == widget.selected
            ? theme.colorScheme.onSurface
            : colors.textMuted,
      ),
    ),
  );
}
