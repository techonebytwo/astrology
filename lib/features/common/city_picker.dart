import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/data/place.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the offline city search sheet. Returns the chosen place.
Future<Place?> showCityPicker(BuildContext context) =>
    showModalBottomSheet<Place>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const FractionallySizedBox(
        heightFactor: 0.92,
        child: CitySearchSheet(),
      ),
    );

class CitySearchSheet extends ConsumerStatefulWidget {
  const CitySearchSheet({super.key});

  @override
  ConsumerState<CitySearchSheet> createState() => _CitySearchSheetState();
}

class _CitySearchSheetState extends ConsumerState<CitySearchSheet> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<Place> _results = const [];
  bool _loading = false;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 120), () => _search(q));
  }

  Future<void> _search(String q) async {
    setState(() {
      _query = q;
      _loading = true;
    });
    final results = await ref.read(cityRepositoryProvider).search(q);
    if (!mounted || q != _query) return;
    setState(() {
      _results = results;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final muted = AppColors.of(context).textMuted;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: _onChanged,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                labelText: l.searchCity,
                hintText: l.searchCityHint,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.edit_location_alt_outlined),
            title: Text(l.enterCoordinates),
            onTap: () async {
              final place = await showDialog<Place>(
                context: context,
                builder: (_) => const ManualPlaceDialog(),
              );
              if (place != null && context.mounted) {
                Navigator.of(context).pop(place);
              }
            },
          ),
          const Divider(),
          Expanded(
            child: _loading && _results.isEmpty
                ? const SkeletonList(lines: 5)
                : _query.trim().isNotEmpty && _results.isEmpty
                ? EmptyState(
                    icon: Icons.travel_explore,
                    title: l.searchCity,
                    body: l.noCitiesFound,
                  )
                : ListView.builder(
                    itemCount: _results.length,
                    itemBuilder: (context, i) {
                      final p = _results[i];
                      return ListTile(
                        leading: Icon(
                          p.country == 'IN'
                              ? Icons.temple_hindu_outlined
                              : Icons.public,
                        ),
                        title: Text(
                          context.isTamil && p.nameTa != null
                              ? p.nameTa!
                              : p.name,
                        ),
                        subtitle: Text(
                          [?p.admin1, ?p.country, p.timeZone].join(' · '),
                          style: TextStyle(color: muted),
                        ),
                        onTap: () => Navigator.of(context).pop(p),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// Manual latitude / longitude / time-zone entry for villages.
class ManualPlaceDialog extends StatefulWidget {
  const ManualPlaceDialog({super.key});

  @override
  State<ManualPlaceDialog> createState() => _ManualPlaceDialogState();
}

class _ManualPlaceDialogState extends State<ManualPlaceDialog> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _lat = TextEditingController();
  final _lon = TextEditingController();
  String _zone = 'Asia/Kolkata';

  @override
  void dispose() {
    _name.dispose();
    _lat.dispose();
    _lon.dispose();
    super.dispose();
  }

  double? _parse(String s) => double.tryParse(s.trim().replaceAll('−', '-'));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    const numberType = TextInputType.numberWithOptions(
      signed: true,
      decimal: true,
    );
    final numberFilter = [
      FilteringTextInputFormatter.allow(RegExp('[-−0-9.]')),
    ];
    return AlertDialog(
      title: Text(l.enterCoordinates),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: l.placeLabel),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? l.placeRequired : null,
              ),
              const SizedBox(height: Space.sm),
              TextFormField(
                controller: _lat,
                keyboardType: numberType,
                inputFormatters: numberFilter,
                decoration: InputDecoration(
                  labelText: l.latitude,
                  helperText: l.latitudeHint,
                ),
                validator: (v) {
                  final d = _parse(v ?? '');
                  return d == null || d < -90 || d > 90
                      ? l.invalidLatitude
                      : null;
                },
              ),
              const SizedBox(height: Space.sm),
              TextFormField(
                controller: _lon,
                keyboardType: numberType,
                inputFormatters: numberFilter,
                decoration: InputDecoration(
                  labelText: l.longitude,
                  helperText: l.longitudeHint,
                ),
                validator: (v) {
                  final d = _parse(v ?? '');
                  return d == null || d < -180 || d > 180
                      ? l.invalidLongitude
                      : null;
                },
              ),
              const SizedBox(height: Space.sm),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.timeZone),
                subtitle: Text(_zone),
                trailing: const Icon(Icons.expand_more),
                onTap: () async {
                  final z = await showModalBottomSheet<String>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (_) => const FractionallySizedBox(
                      heightFactor: 0.9,
                      child: TimeZonePicker(),
                    ),
                  );
                  if (z != null) setState(() => _zone = z);
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (!(_form.currentState?.validate() ?? false)) return;
            if (!isValidZone(_zone)) return;
            Navigator.pop(
              context,
              Place(
                name: _name.text.trim(),
                latitude: _parse(_lat.text)!,
                longitude: _parse(_lon.text)!,
                timeZone: _zone,
              ),
            );
          },
          child: Text(l.ok),
        ),
      ],
    );
  }
}

/// Searchable list of all IANA time zones.
class TimeZonePicker extends StatefulWidget {
  const TimeZonePicker({super.key});

  @override
  State<TimeZonePicker> createState() => _TimeZonePickerState();
}

class _TimeZonePickerState extends State<TimeZonePicker> {
  late final List<String> _all = allZoneNames();
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final filtered = _q.isEmpty
        ? _all
        : _all
              .where((z) => z.toLowerCase().contains(_q.toLowerCase()))
              .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(Space.md),
          child: TextField(
            autofocus: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              labelText: l.searchTimeZone,
            ),
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, i) => ListTile(
              title: Text(filtered[i]),
              onTap: () => Navigator.pop(context, filtered[i]),
            ),
          ),
        ),
      ],
    );
  }
}
