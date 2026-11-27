import 'package:jathagam/core/astro/models/chart.dart';
import 'package:jathagam/core/astro/models/enums.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Status labels (retrograde, combust, dignity) for a planet.
List<String> planetStatus(BuildContext context, PlanetPosition p) {
  final l = context.l10n;
  return [
    if (p.retrograde && !p.planet.isNode) l.retrograde,
    if (p.combust) l.combust,
    switch (p.dignity) {
      Dignity.exalted => l.exalted,
      Dignity.debilitated => l.debilitated,
      Dignity.ownSign => l.ownSign,
      Dignity.neutral => '',
    },
  ].where((e) => e.isNotEmpty).toList();
}

/// Centre title lines for a chart.
List<String> chartTitle(
  BuildContext context,
  JathagamChart c, {
  required bool navamsa,
}) {
  final l = context.l10n;
  final b = c.birth;
  return [
    if (navamsa) l.navamsamChart else l.raasiChart,
    b.name,
    '${b.day.toString().padLeft(2, '0')}-${b.month.toString().padLeft(2, '0')}-${b.year}',
  ];
}
