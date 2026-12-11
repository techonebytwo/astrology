import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/core/astro/time_conversion.dart';
import 'package:jathagam/core/data/place.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/core/utils/formatters.dart';
import 'package:jathagam/features/common/city_picker.dart';
import 'package:jathagam/features/profile_form/wheel_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Create or edit a profile: Name & gender → Date & time → Place.
class ProfileFormScreen extends ConsumerStatefulWidget {
  const ProfileFormScreen({
    super.key,
    this.profileId,
    this.returnSelection = false,
    this.returnUnsaved = false,
    this.viewOnly = false,
  });

  final int? profileId;

  /// When true, pops with the new profile id instead of opening the chart.
  final bool returnSelection;

  /// When true, nothing is saved: pops with the entered [BirthData].
  final bool returnUnsaved;

  /// When true, the main button shows the Jathagam without saving.
  final bool viewOnly;

  @override
  ConsumerState<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends ConsumerState<ProfileFormScreen> {
  static const minYear = 1800;
  static const maxYear = 2399;

  final _nameKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  int _step = 0;
  Gender _gender = Gender.male;
  int _year = 1990;
  int _month = 1;
  int _day = 1;
  int _hour12 = 6;
  int _minute = 0;
  bool _pm = false;
  bool _timeUnknown = false;
  Place? _place;
  bool _saving = false;
  bool _loaded = false;
  String? _placeError;

  @override
  void initState() {
    super.initState();
    if (widget.profileId == null) {
      _loaded = true;
    } else {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final p = await ref.read(profileRepositoryProvider).byId(widget.profileId!);
    if (!mounted) return;
    if (p != null) {
      final b = p.birth;
      _name.text = b.name;
      _gender = b.gender;
      _year = b.year;
      _month = b.month;
      _day = b.day;
      _pm = b.hour >= 12;
      _hour12 = b.hour % 12 == 0 ? 12 : b.hour % 12;
      _minute = b.minute;
      _timeUnknown = b.timeUnknown;
      _place = Place(
        name: b.placeName,
        latitude: b.latitude,
        longitude: b.longitude,
        timeZone: b.timeZone,
      );
    }
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  int get _hour24 {
    if (_timeUnknown) return 12;
    final h = _hour12 % 12;
    return _pm ? h + 12 : h;
  }

  int _daysIn(int y, int m) => DateTime.utc(y, m + 1, 0).day;

  BirthData _birth() => BirthData(
    name: _name.text.trim(),
    gender: _gender,
    year: _year,
    month: _month,
    day: _day,
    hour: _hour24,
    minute: _timeUnknown ? 0 : _minute,
    timeUnknown: _timeUnknown,
    placeName: _place!.label(tamil: false),
    latitude: _place!.latitude,
    longitude: _place!.longitude,
    timeZone: _place!.timeZone,
  );

  bool _validateStep(int step) {
    switch (step) {
      case 0:
        return _nameKey.currentState?.validate() ?? false;
      case 1:
        return _year >= minYear && _year <= maxYear;
      default:
        final ok = _place != null;
        setState(() => _placeError = ok ? null : context.l10n.placeRequired);
        return ok;
    }
  }

  bool _validateAll() {
    for (var s = 0; s < 3; s++) {
      if (!_validateStep(s)) {
        setState(() => _step = s);
        return false;
      }
    }
    return true;
  }

  /// Uses the details without storing anything.
  void _useWithoutSaving() {
    if (!_validateAll()) return;
    final birth = _birth();
    if (widget.returnUnsaved) {
      context.pop(birth);
    } else {
      unawaited(context.push(Routes.viewJathagam, extra: birth));
    }
  }

  Future<void> _save() async {
    if (widget.returnUnsaved || widget.viewOnly) {
      _useWithoutSaving();
      return;
    }
    if (!_validateAll()) return;
    setState(() => _saving = true);
    final birth = _birth();
    final repo = ref.read(profileRepositoryProvider);
    try {
      final chart = await ref
          .read(astroEngineProvider)
          .chart(birth, ref.read(settingsProvider).astro);
      final h = (
        moonRasi: chart.moon.rasi,
        moonNakshatra: chart.moon.nakshatra,
        lagnaRasi: chart.lagna.rasi,
      );
      final int id;
      if (widget.profileId == null) {
        id = await repo.create(birth, h);
      } else {
        id = widget.profileId!;
        await repo.update(id, birth, h);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.profileSaved)));
      if (widget.returnSelection) {
        context.pop(id);
      } else if (widget.profileId != null) {
        context.pop();
      } else {
        context.pushReplacement(Routes.jathagam(id));
      }
    } on Object catch (e, s) {
      AppLogger.instance?.error(e, s, 'save profile');
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.errorTitle)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PageScaffold(
      appBar: AppBar(
        title: Text(
          widget.viewOnly
              ? l.quickJathagam
              : widget.profileId == null
              ? l.newProfile
              : l.editProfile,
        ),
      ),
      body: !_loaded
          ? const SkeletonList()
          : Stepper(
              currentStep: _step,
              onStepTapped: (s) {
                if (s < _step || _validateStep(_step)) {
                  setState(() => _step = s);
                }
              },
              onStepContinue: () {
                if (!_validateStep(_step)) return;
                if (_step < 2) {
                  setState(() => _step++);
                } else {
                  unawaited(_save());
                }
              },
              onStepCancel: _step == 0 ? null : () => setState(() => _step--),
              controlsBuilder: (context, details) =>
                  Padding(
                    padding: const EdgeInsets.only(top: Space.md),
                    child: Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            onPressed: _saving ? null : details.onStepContinue,
                            child: _saving
                                ? const SizedBox.square(
                                    dimension: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    _step < 2
                                        ? l.next
                                        : widget.returnUnsaved
                                        ? l.useTheseDetails
                                        : widget.viewOnly
                                        ? l.viewJathagam
                                        : l.saveProfile,
                                  ),
                          ),
                        ),
                        if (details.onStepCancel != null) ...[
                          const SizedBox(width: Space.sm),
                          TextButton(
                            onPressed: details.onStepCancel,
                            child: Text(l.back),
                          ),
                        ],
                      ],
                    ),
                  ).withViewOption(
                    show:
                        _step == 2 &&
                        widget.profileId == null &&
                        !widget.returnSelection &&
                        !widget.returnUnsaved &&
                        !widget.viewOnly,
                    label: l.viewWithoutSaving,
                    onPressed: _saving ? null : _useWithoutSaving,
                  ),
              steps: [
                Step(
                  title: Text(l.stepNameGender),
                  isActive: _step >= 0,
                  state: _step > 0 ? StepState.complete : StepState.indexed,
                  content: _nameStep(context),
                ),
                Step(
                  title: Text(l.stepDateTime),
                  isActive: _step >= 1,
                  state: _step > 1 ? StepState.complete : StepState.indexed,
                  content: _dateStep(context),
                ),
                Step(
                  title: Text(l.stepPlace),
                  isActive: _step >= 2,
                  content: _placeStep(context),
                ),
              ],
            ),
    );
  }

  Widget _nameStep(BuildContext context) {
    final l = context.l10n;
    return Form(
      key: _nameKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            maxLength: 80,
            decoration: InputDecoration(
              labelText: l.name,
              hintText: l.nameHint,
            ),
            validator: (v) => (v ?? '').trim().isEmpty ? l.nameRequired : null,
          ),
          const SizedBox(height: Space.sm),
          Text(l.gender, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: Space.xs),
          SegmentedButton<Gender>(
            segments: [
              ButtonSegment(value: Gender.male, label: Text(l.male)),
              ButtonSegment(value: Gender.female, label: Text(l.female)),
              ButtonSegment(value: Gender.other, label: Text(l.other)),
            ],
            selected: {_gender},
            onSelectionChanged: (s) => setState(() => _gender = s.first),
          ),
        ],
      ),
    );
  }

  Widget _dateStep(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final months = [
      for (var m = 1; m <= 12; m++)
        DateFormat.MMM(lang).format(DateTime(2000, m)),
    ];
    final days = _daysIn(_year, _month);
    if (_day > days) _day = days;
    final muted = AppColors.of(context).textMuted;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.dateOfBirth, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: Space.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              WheelPicker(
                semanticLabel: '${l.dateOfBirth} day',
                itemCount: days,
                selected: _day - 1,
                itemLabel: (i) => '${i + 1}',
                onChanged: (i) => setState(() => _day = i + 1),
                width: 64,
              ),
              const SizedBox(width: Space.xs),
              WheelPicker(
                semanticLabel: '${l.dateOfBirth} month',
                itemCount: 12,
                selected: _month - 1,
                itemLabel: (i) => months[i],
                onChanged: (i) => setState(() => _month = i + 1),
                width: 96,
              ),
              const SizedBox(width: Space.xs),
              WheelPicker(
                semanticLabel: '${l.dateOfBirth} year',
                itemCount: maxYear - minYear + 1,
                selected: _year - minYear,
                itemLabel: (i) => '${minYear + i}',
                onChanged: (i) => setState(() => _year = minYear + i),
                width: 88,
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.md),
        Text(l.timeOfBirth, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: Space.xs),
        AnimatedOpacity(
          duration: Motion.fast,
          opacity: _timeUnknown ? 0.35 : 1,
          child: IgnorePointer(
            ignoring: _timeUnknown,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  WheelPicker(
                    semanticLabel: '${l.timeOfBirth} hour',
                    itemCount: 12,
                    looping: true,
                    selected: _hour12 - 1,
                    itemLabel: (i) => '${i + 1}',
                    onChanged: (i) => setState(() => _hour12 = i + 1),
                    width: 64,
                  ),
                  const SizedBox(width: Space.xs),
                  WheelPicker(
                    semanticLabel: '${l.timeOfBirth} minute',
                    itemCount: 60,
                    looping: true,
                    selected: _minute,
                    itemLabel: (i) => i.toString().padLeft(2, '0'),
                    onChanged: (i) => setState(() => _minute = i),
                    width: 64,
                  ),
                  const SizedBox(width: Space.xs),
                  WheelPicker(
                    semanticLabel: '${l.am} / ${l.pm}',
                    itemCount: 2,
                    selected: _pm ? 1 : 0,
                    itemLabel: (i) => i == 0 ? l.am : l.pm,
                    onChanged: (i) => setState(() => _pm = i == 1),
                    width: 104,
                  ),
                ],
              ),
            ),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _timeUnknown,
          title: Text(l.timeUnknown),
          onChanged: (v) => setState(() => _timeUnknown = v),
        ),
        if (_timeUnknown)
          Container(
            padding: const EdgeInsets.all(Space.sm),
            decoration: BoxDecoration(
              color: AppColors.of(context).medium.withValues(alpha: 0.12),
              borderRadius: Radii.buttonRadius,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.of(context).medium,
                ),
                const SizedBox(width: Space.xs),
                Expanded(
                  child: Text(
                    l.timeUnknownWarning,
                    style: TextStyle(color: muted),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _placeStep(BuildContext context) {
    final l = context.l10n;
    final place = _place;
    String? offsetNote;
    if (place != null) {
      final r = resolveLocalTime(
        place.timeZone,
        _year,
        _month,
        _day,
        _hour24,
        _timeUnknown ? 0 : _minute,
      );
      offsetNote = l.utcOffsetConfirm(formatOffset(r.offset));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassCard(
          blur: false,
          borderColor: _placeError != null
              ? Theme.of(context).colorScheme.error
              : null,
          onTap: () async {
            final p = await showCityPicker(context);
            if (p != null) {
              setState(() {
                _place = p;
                _placeError = null;
              });
            }
          },
          child: Row(
            children: [
              Icon(
                Icons.place_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  place?.label(tamil: context.isTamil) ?? l.searchCity,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const Icon(Icons.search),
            ],
          ),
        ),
        if (_placeError != null)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs, left: Space.sm),
            child: Text(
              _placeError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (place != null) ...[
          const SizedBox(height: Space.sm),
          Text(
            '${place.latitude.toStringAsFixed(4)}, ${place.longitude.toStringAsFixed(4)} · ${place.timeZone}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: Space.xs),
          Row(
            children: [
              Icon(
                Icons.schedule,
                size: 18,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: Space.xs),
              Expanded(
                child: Text(
                  offsetNote!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

extension on Widget {
  /// Adds a secondary "view without saving" button under the step controls.
  Widget withViewOption({
    required bool show,
    required String label,
    required VoidCallback? onPressed,
  }) {
    if (!show) return this;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        this,
        const SizedBox(height: Space.xs),
        OutlinedButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.visibility_outlined),
          label: Text(label),
        ),
      ],
    );
  }
}
