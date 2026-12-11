import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/data/place.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/common/city_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Time and place of a prasna (defaults: now, at the Panchangam city).
class PrasnaMoment {
  const PrasnaMoment({required this.utc, required this.place});

  final DateTime utc;
  final Place place;

  PrasnaMoment copyWith({DateTime? utc, Place? place}) =>
      PrasnaMoment(utc: utc ?? this.utc, place: place ?? this.place);
}

class MomentPicker extends ConsumerWidget {
  const MomentPicker({required this.value, required this.onChanged, super.key});

  final PrasnaMoment value;
  final ValueChanged<PrasnaMoment> onChanged;

  Future<void> _pickTime(BuildContext context) async {
    final zone = value.place.timeZone;
    final wall = toZoneWallClock(zone, value.utc);
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(wall.year, wall.month, wall.day),
      firstDate: DateTime(1900),
      lastDate: DateTime(2399),
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: wall.hour, minute: wall.minute),
    );
    if (time == null) return;
    final utc = resolveLocalTime(
      zone,
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    ).utc;
    onChanged(value.copyWith(utc: utc));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final zone = value.place.timeZone;
    return GlassCard(
      blur: false,
      padding: const EdgeInsets.symmetric(vertical: Space.xxs),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.schedule),
            title: Text(l.prasnaTime),
            subtitle: Text(
              '${formatDateAt(value.utc, zone, context.lang)} · ${formatTimeAt(value.utc, zone, context.lang)}',
            ),
            trailing: TextButton(
              onPressed: () =>
                  onChanged(value.copyWith(utc: DateTime.now().toUtc())),
              child: Text(l.now),
            ),
            onTap: () => _pickTime(context),
          ),
          ListTile(
            leading: const Icon(Icons.place_outlined),
            title: Text(l.prasnaPlace),
            subtitle: Text(
              value.place.label(tamil: context.isTamil),
              style: theme.textTheme.bodySmall,
            ),
            onTap: () async {
              final p = await showCityPicker(context);
              if (p != null) onChanged(value.copyWith(place: p));
            },
          ),
        ],
      ),
    );
  }
}
