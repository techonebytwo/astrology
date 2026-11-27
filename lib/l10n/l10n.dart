import 'package:jathagam/l10n/astro_names.dart';
import 'package:jathagam/l10n/gen/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

export 'package:jathagam/l10n/astro_names.dart';
export 'package:jathagam/l10n/gen/app_localizations.dart';

/// Shorthands for localisation lookups.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String get lang => Localizations.localeOf(this).languageCode;

  bool get isTamil => lang == 'ta';

  AstroNames get names => AstroNames.of(lang);
}
