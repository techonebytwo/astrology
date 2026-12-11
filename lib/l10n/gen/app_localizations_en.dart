// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Jathagam';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get retry => 'Try again';

  @override
  String get close => 'Close';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get loading => 'Loading…';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorBody =>
      'Please try again. If it keeps happening, share the log from Settings → About.';

  @override
  String get disclaimer =>
      'Astrology is a traditional belief system; use it for guidance only.';

  @override
  String get notReviewedNote =>
      'This text is awaiting review by a Tamil editor.';

  @override
  String get onbTitle1 => 'Your Jathagam, beautifully';

  @override
  String get onbBody1 =>
      'Raasi and Navamsam charts, planets, dasa periods and yogams — calculated precisely with the Swiss Ephemeris.';

  @override
  String get onbTitle2 => 'Porutham in a moment';

  @override
  String get onbBody2 =>
      'Check all ten marriage poruthams between two profiles, with clear explanations for each.';

  @override
  String get onbTitle3 => 'Private by design';

  @override
  String get onbBody3 =>
      'No sign-up, no internet needed. Your profiles never leave this phone.';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get chooseCity => 'Choose your city';

  @override
  String get chooseCityBody =>
      'Used for today\'s Panchangam — sunrise, Rahu Kalam and more. You can change it later.';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get todayPanchangam => 'Today\'s Panchangam';

  @override
  String get tithi => 'Tithi';

  @override
  String get nakshatra => 'Nakshatra';

  @override
  String get yogam => 'Yogam';

  @override
  String get karanam => 'Karanam';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get sunset => 'Sunset';

  @override
  String get rahuKalam => 'Rahu Kalam';

  @override
  String get yamagandam => 'Yamagandam';

  @override
  String get kuligai => 'Kuligai';

  @override
  String get nallaNeram => 'Nalla Neram';

  @override
  String get abhijit => 'Abhijit';

  @override
  String get nallaNeramNote =>
      'Daytime periods free of Rahu Kalam, Yamagandam and Kuligai.';

  @override
  String untilTime(String time) {
    return 'until $time';
  }

  @override
  String rahuKalamIn(String duration) {
    return 'Rahu Kalam starts in $duration';
  }

  @override
  String rahuKalamNow(String duration) {
    return 'Rahu Kalam now · ends in $duration';
  }

  @override
  String get rahuKalamOver => 'Today\'s Rahu Kalam is over';

  @override
  String durationHm(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durationM(int m) {
    return '$m min';
  }

  @override
  String tamilDate(String month, int day, String year) {
    return '$month $day, $year';
  }

  @override
  String tamilYearLabel(String name) {
    return '$name year';
  }

  @override
  String get myProfiles => 'My profiles';

  @override
  String get seeAll => 'See all';

  @override
  String get noProfilesTitle => 'No profiles yet';

  @override
  String get noProfilesBody => 'Create your first Jathagam to see it here.';

  @override
  String get newJathagam => 'New Jathagam';

  @override
  String get poruthamCheck => 'Porutham check';

  @override
  String get changeCity => 'Change city';

  @override
  String get panchangamError => 'Couldn\'t calculate today\'s Panchangam.';

  @override
  String get allProfiles => 'All profiles';

  @override
  String get stepNameGender => 'Name';

  @override
  String get stepDateTime => 'Date & time';

  @override
  String get stepPlace => 'Place';

  @override
  String get name => 'Name';

  @override
  String get nameHint => 'Full name';

  @override
  String get nameRequired => 'Please enter a name';

  @override
  String get gender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get other => 'Other';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get timeOfBirth => 'Time of birth';

  @override
  String get am => 'AM';

  @override
  String get pm => 'PM';

  @override
  String get timeUnknown => 'I don\'t know the exact time';

  @override
  String get timeUnknownWarning =>
      'Without the birth time, the Lagnam, houses and dasa dates may be wrong. Noon will be used.';

  @override
  String get dateOutOfRange => 'Please choose a date between 1800 and 2399.';

  @override
  String get placeOfBirth => 'Place of birth';

  @override
  String get searchCity => 'Search city or town';

  @override
  String get searchCityHint => 'e.g. Madurai, மதுரை, London';

  @override
  String get noCitiesFound =>
      'No matching places. Try another spelling or enter coordinates.';

  @override
  String get enterCoordinates => 'Enter coordinates manually';

  @override
  String get placeLabel => 'Place name';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get latitudeHint => '−90 to 90 (north positive)';

  @override
  String get longitudeHint => '−180 to 180 (east positive)';

  @override
  String get timeZone => 'Time zone';

  @override
  String get invalidLatitude => 'Enter a latitude between −90 and 90';

  @override
  String get invalidLongitude => 'Enter a longitude between −180 and 180';

  @override
  String get invalidTimeZone => 'Choose a valid time zone';

  @override
  String get placeRequired => 'Please choose a place';

  @override
  String utcOffsetConfirm(String offset) {
    return 'Local time is UTC$offset on this date. Please confirm it is correct.';
  }

  @override
  String get saveProfile => 'Save & view Jathagam';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get newProfile => 'New profile';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get selectTimeZone => 'Select time zone';

  @override
  String get searchTimeZone => 'Search time zones';

  @override
  String get tabCharts => 'Charts';

  @override
  String get tabPlanets => 'Planets';

  @override
  String get tabDasa => 'Dasa';

  @override
  String get tabYogam => 'Yogam & Dosham';

  @override
  String get tabBhava => 'Bhava';

  @override
  String get tabPalan => 'Palan';

  @override
  String get raasiChart => 'Raasi';

  @override
  String get navamsamChart => 'Navamsam';

  @override
  String get chartStyle => 'Chart style';

  @override
  String get southIndian => 'South Indian';

  @override
  String get northIndian => 'North Indian';

  @override
  String get eastIndian => 'East Indian';

  @override
  String get lagnam => 'Lagnam';

  @override
  String get rasi => 'Rasi';

  @override
  String get star => 'Star';

  @override
  String get padam => 'Padam';

  @override
  String get planet => 'Planet';

  @override
  String get degree => 'Degree';

  @override
  String get lord => 'Lord';

  @override
  String get status => 'Status';

  @override
  String get retrograde => 'Retrograde';

  @override
  String get combust => 'Combust';

  @override
  String get exalted => 'Exalted';

  @override
  String get debilitated => 'Debilitated';

  @override
  String get ownSign => 'Own sign';

  @override
  String get mahaDasa => 'Maha Dasa';

  @override
  String get bhukti => 'Bhukti';

  @override
  String get antharam => 'Antharam';

  @override
  String get runningNow => 'Running now';

  @override
  String dasaBalance(String lord, int years, int months, int days) {
    return 'Balance at birth: $lord dasa $years y $months m $days d';
  }

  @override
  String periodRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String dasaOf(String lord) {
    return '$lord dasa';
  }

  @override
  String get noYogams =>
      'No classical yogams from this list were found in the chart.';

  @override
  String get yogamsSection => 'Yogams';

  @override
  String get doshamsSection => 'Doshams';

  @override
  String get noDoshams => 'No doshams from this list were found.';

  @override
  String get cancelledLabel => 'Cancelled (exception applies)';

  @override
  String get presentLabel => 'Present';

  @override
  String houseN(int n) {
    return 'House $n';
  }

  @override
  String get occupants => 'Occupants';

  @override
  String get noOccupants => 'Empty';

  @override
  String get bhavaMadhya => 'Madhya';

  @override
  String get bhavaSandhi => 'Sandhi';

  @override
  String get bhavaNote =>
      'Whole-sign houses from the Lagnam. Madhya and sandhi are Sripati (Porphyry-based) values.';

  @override
  String get lagnaPalan => 'By Lagnam';

  @override
  String get rasiPalan => 'By Rasi';

  @override
  String get nakshatraPalan => 'By Nakshatra';

  @override
  String get planetInHouse => 'Planets in houses';

  @override
  String padamNote(int n) {
    return 'Padam $n';
  }

  @override
  String get shareImage => 'Share chart image';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get deleteProfileTitle => 'Delete this profile?';

  @override
  String deleteProfileBody(String name) {
    return '$name will be removed from this device. This cannot be undone.';
  }

  @override
  String get profileDeleted => 'Profile deleted';

  @override
  String get profileNotFound => 'This profile no longer exists.';

  @override
  String get calculating => 'Calculating your Jathagam…';

  @override
  String ayanamsaValue(String value) {
    return 'Ayanamsa $value';
  }

  @override
  String utcLabel(String offset) {
    return 'UTC$offset';
  }

  @override
  String chartCellLabel(String sign, String planets) {
    return '$sign: $planets';
  }

  @override
  String chartCellEmpty(String sign) {
    return '$sign: no planets';
  }

  @override
  String houseSheetTitle(String sign, int n) {
    return '$sign · house $n';
  }

  @override
  String get timeUnknownBanner =>
      'Birth time unknown — Lagnam and houses are approximate.';

  @override
  String get moreActions => 'More actions';

  @override
  String get chooseBride => 'Bride';

  @override
  String get chooseGroom => 'Groom';

  @override
  String get selectProfile => 'Select a profile';

  @override
  String get createProfile => 'Create new profile';

  @override
  String get matchNow => 'Check porutham';

  @override
  String get poruthamTitle => 'Porutham';

  @override
  String get poruthamResult => 'Matching result';

  @override
  String scoreOutOf(String score) {
    return '$score / 10';
  }

  @override
  String get good => 'Good';

  @override
  String get medium => 'Medium';

  @override
  String get bad => 'Not matching';

  @override
  String get rajjuWarning =>
      'Rajju does not match. Traditionally this is treated as a strong warning — please consult an experienced astrologer.';

  @override
  String get sevvaiComparison => 'Sevvai Dosham comparison';

  @override
  String get sevvaiPresent => 'Sevvai Dosham present';

  @override
  String get sevvaiCancelled => 'Sevvai Dosham cancelled by an exception';

  @override
  String get sevvaiNone => 'No Sevvai Dosham';

  @override
  String get sevvaiBalanced =>
      'Both charts have the same Sevvai Dosham status, which is traditionally considered balanced.';

  @override
  String get sevvaiUnbalanced =>
      'Only one chart has an active Sevvai Dosham; traditionally this calls for careful consideration.';

  @override
  String get poruthamDisclaimer =>
      'Porutham is traditional guidance only. Character, understanding and mutual respect matter most.';

  @override
  String get needTwoProfiles => 'Choose both the bride and the groom.';

  @override
  String get sameProfileError => 'Choose two different profiles.';

  @override
  String get sharePorutham => 'Share result';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get tamil => 'தமிழ்';

  @override
  String get english => 'English';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'Follow system';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get calculation => 'Calculation';

  @override
  String get ayanamsa => 'Ayanamsa';

  @override
  String get ayanamsaLahiri => 'Lahiri (Chitrapaksha)';

  @override
  String get ayanamsaRaman => 'Raman';

  @override
  String get ayanamsaKp => 'KP (Krishnamurti)';

  @override
  String get nodeType => 'Rahu / Ketu';

  @override
  String get meanNode => 'Mean node';

  @override
  String get trueNode => 'True node';

  @override
  String get dasaYear => 'Dasa year length';

  @override
  String get days365 => '365.25 days';

  @override
  String get days360 => '360 days';

  @override
  String get defaultCity => 'Panchangam city';

  @override
  String get appearance => 'Appearance';

  @override
  String get dataSection => 'Your data';

  @override
  String get exportBackup => 'Back up profiles';

  @override
  String get exportBackupBody => 'Save a JSON file using the share sheet.';

  @override
  String get importBackup => 'Restore profiles';

  @override
  String get importBackupBody => 'Import a Jathagam JSON backup file.';

  @override
  String importedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profiles restored',
      one: '1 profile restored',
      zero: 'No new profiles found',
    );
    return '$_temp0';
  }

  @override
  String get importFailed => 'That file is not a valid Jathagam backup.';

  @override
  String get about => 'About';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get licences => 'Licences';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get rateApp => 'Rate the app';

  @override
  String get rateAppBody =>
      'Thank you! Please rate Jathagam on your app store.';

  @override
  String get logs => 'Diagnostic log';

  @override
  String get shareLogs => 'Share log';

  @override
  String get clearLogs => 'Clear log';

  @override
  String get noLogs => 'The log is empty.';

  @override
  String get aboutBody =>
      'Jathagam calculates Tamil horoscopes fully offline. Planetary positions come from the Swiss Ephemeris.';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditSwissEph =>
      'Swiss Ephemeris © Astrodienst AG, Zürich — used under the GNU Affero General Public License v3.';

  @override
  String get creditGeoNames =>
      'City data © GeoNames (geonames.org), licensed under CC BY 4.0. Modified: filtered and re-indexed.';

  @override
  String get creditFonts =>
      'Noto Sans Tamil, Noto Serif Tamil and Inter fonts — SIL Open Font License 1.1.';

  @override
  String get sourceCode => 'Source code';

  @override
  String sourceCodeBody(String url) {
    return 'Jathagam is free software under the GNU AGPL v3. You can get its complete source code at $url';
  }

  @override
  String get linkCopied => 'Link copied';

  @override
  String get privacyBody =>
      'Jathagam works entirely on your device.\n\n• No account, sign-up or login.\n• No analytics or tracking SDKs.\n• Profiles and settings are stored only in this app\'s private storage.\n• Backups are files that you create and share yourself.\n• The app needs no permissions.\n\nIf advertising is enabled in a build, Google Mobile Ads may process device identifiers after you give consent through the consent form; you can change this choice at any time in Settings.\n\nDeleting the app deletes all of its data.';

  @override
  String get adsPrivacy => 'Ad privacy choices';

  @override
  String get logSaved => 'Log ready to share';

  @override
  String get consentRequired => 'Your consent choices are needed to show ads.';

  @override
  String get tapToZoom => 'Pinch to zoom · tap a house for details';

  @override
  String get fullView => 'Full page view';

  @override
  String get viewWithoutSaving => 'View without saving';

  @override
  String get viewJathagam => 'View Jathagam';

  @override
  String get quickJathagam => 'Quick Jathagam';

  @override
  String get useTheseDetails => 'Use these details';

  @override
  String get enterWithoutSaving => 'Enter details (don\'t save)';

  @override
  String get enterWithoutSavingBody =>
      'Used only for this match; nothing is stored.';

  @override
  String get dasavidhaPorutham => 'Dasavidha Porutham (10 poruthams)';

  @override
  String get nakshatraPorutham => 'Nakshatra Porutham';

  @override
  String get nakshatraPoruthamNote =>
      'Partner stars graded from the ten poruthams: Rajju and Vedhai must match; 7+ is Good, 5+ is Medium. Printed almanac tables can differ slightly.';

  @override
  String starsForBride(String star) {
    return 'Groom stars for the bride ($star)';
  }

  @override
  String starsForGroom(String star) {
    return 'Bride stars for the groom ($star)';
  }

  @override
  String get dasaPorutham => 'Dasa-Bhukti Porutham';

  @override
  String get upcomingDasa => 'Upcoming maha dasas (15 years)';

  @override
  String get noDasaSandhi =>
      'No dasa sandhi: their maha dasa changes are more than a year apart.';

  @override
  String dasaSandhiWarning(
    String brideLord,
    String brideDate,
    String groomLord,
    String groomDate,
  ) {
    return 'Dasa sandhi: bride\'s $brideLord dasa begins $brideDate and groom\'s $groomLord dasa begins $groomDate — within a year of each other.';
  }

  @override
  String sameDasaNote(String lord) {
    return 'Both are running $lord maha dasa now.';
  }

  @override
  String get dasaPoruthamRule =>
      'Rule used: maha dasa changes of both within 12 months (dasa sandhi) are avoided; both running the same maha dasa is treated as medium. Traditions differ — awaiting expert review.';

  @override
  String get birthDetails => 'Birth details';

  @override
  String get birthPanchangam => 'Panchangam at birth';

  @override
  String get dasaBalanceShort => 'Dasa balance (y/m/d)';

  @override
  String get weekday => 'Weekday';

  @override
  String get tamilDateLabel => 'Tamil date';

  @override
  String get hora => 'Hora';

  @override
  String get prasannam => 'Prasannam';

  @override
  String get kpPrasannam => 'KP Prasannam';

  @override
  String get prasnaTime => 'Time of question';

  @override
  String get prasnaPlace => 'Place';

  @override
  String get now => 'Now';

  @override
  String get chooseArudha => 'Choose the Arudam';

  @override
  String get arudhaHelp =>
      'Ask the person to pick one rasi (or use the rasi you follow for Arudam).';

  @override
  String get castPrasna => 'Cast prasna';

  @override
  String get prasnaScopeNote =>
      'Shows the chart of the moment (Udayam), Arudam and Panchangam. Prasna Marga, Ashtamangala and Jamakol interpretations are not included.';

  @override
  String get udayam => 'Udayam (rising)';

  @override
  String get arudam => 'Arudam';

  @override
  String get udayamFromArudam => 'Udayam from Arudam';

  @override
  String get housesFromArudam => 'Planets counted from Arudam';

  @override
  String get kpNumber => 'Number (1–249)';

  @override
  String get kpNumberHelp =>
      'Ask the person to say a number between 1 and 249.';

  @override
  String get kpNumberInvalid => 'Enter a number from 1 to 249';

  @override
  String get kpQuestion => 'Question';

  @override
  String get kpqMarriage => 'Marriage';

  @override
  String get kpqJob => 'Job / career';

  @override
  String get kpqHealth => 'Recovery from illness';

  @override
  String get kpqProperty => 'Property / house';

  @override
  String get kpqChild => 'Child birth';

  @override
  String get kpqTravel => 'Foreign travel';

  @override
  String get kpqLitigation => 'Court case';

  @override
  String get kpqEducation => 'Education / exam';

  @override
  String get kpScopeNote =>
      'KP horary with KP ayanamsa and Placidus cusps. The result applies the main-cusp sub-lord rule and is indicative only.';

  @override
  String get kpVerdict => 'Indication';

  @override
  String kpVerdictDetail(
    int cusp,
    String subLord,
    String starLord,
    String houses,
  ) {
    return 'Cusp $cusp sub lord is $subLord; its star lord $starLord signifies houses $houses.';
  }

  @override
  String kpHouses(String fav, String adv) {
    return 'Favourable houses: $fav · Adverse: $adv';
  }

  @override
  String kpHits(String fav, String adv) {
    return 'Signified favourable: $fav · adverse: $adv';
  }

  @override
  String get kpRulingPlanets => 'Ruling planets';

  @override
  String get kpDayLord => 'Day lord';

  @override
  String get kpMoonStar => 'Moon star lord';

  @override
  String get kpMoonSign => 'Moon sign lord';

  @override
  String get kpLagnaStar => 'Lagna star lord';

  @override
  String get kpLagnaSign => 'Lagna sign lord';

  @override
  String get kpCusps => 'Cusps';

  @override
  String get kpSign => 'Sign lord';

  @override
  String get kpStar => 'Star lord';

  @override
  String get kpSub => 'Sub lord';

  @override
  String get kpHouse => 'House';

  @override
  String get kpSignificators => 'House significators';

  @override
  String get kpSignificatorsNote =>
      'A: planets in the star of occupants · B: occupants · C: planets in the star of the house lord · D: house lord.';

  @override
  String get tools => 'Prasannam tools';
}
