import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Jathagam'**
  String get appTitle;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorBody.
  ///
  /// In en, this message translates to:
  /// **'Please try again. If it keeps happening, share the log from Settings → About.'**
  String get errorBody;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Astrology is a traditional belief system; use it for guidance only.'**
  String get disclaimer;

  /// No description provided for @notReviewedNote.
  ///
  /// In en, this message translates to:
  /// **'This text is awaiting review by a Tamil editor.'**
  String get notReviewedNote;

  /// No description provided for @onbTitle1.
  ///
  /// In en, this message translates to:
  /// **'Your Jathagam, beautifully'**
  String get onbTitle1;

  /// No description provided for @onbBody1.
  ///
  /// In en, this message translates to:
  /// **'Raasi and Navamsam charts, planets, dasa periods and yogams — calculated precisely with the Swiss Ephemeris.'**
  String get onbBody1;

  /// No description provided for @onbTitle2.
  ///
  /// In en, this message translates to:
  /// **'Porutham in a moment'**
  String get onbTitle2;

  /// No description provided for @onbBody2.
  ///
  /// In en, this message translates to:
  /// **'Check all ten marriage poruthams between two profiles, with clear explanations for each.'**
  String get onbBody2;

  /// No description provided for @onbTitle3.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get onbTitle3;

  /// No description provided for @onbBody3.
  ///
  /// In en, this message translates to:
  /// **'No sign-up, no internet needed. Your profiles never leave this phone.'**
  String get onbBody3;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @chooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose your city'**
  String get chooseCity;

  /// No description provided for @chooseCityBody.
  ///
  /// In en, this message translates to:
  /// **'Used for today\'s Panchangam — sunrise, Rahu Kalam and more. You can change it later.'**
  String get chooseCityBody;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @todayPanchangam.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Panchangam'**
  String get todayPanchangam;

  /// No description provided for @tithi.
  ///
  /// In en, this message translates to:
  /// **'Tithi'**
  String get tithi;

  /// No description provided for @nakshatra.
  ///
  /// In en, this message translates to:
  /// **'Nakshatra'**
  String get nakshatra;

  /// No description provided for @yogam.
  ///
  /// In en, this message translates to:
  /// **'Yogam'**
  String get yogam;

  /// No description provided for @karanam.
  ///
  /// In en, this message translates to:
  /// **'Karanam'**
  String get karanam;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @sunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// No description provided for @rahuKalam.
  ///
  /// In en, this message translates to:
  /// **'Rahu Kalam'**
  String get rahuKalam;

  /// No description provided for @yamagandam.
  ///
  /// In en, this message translates to:
  /// **'Yamagandam'**
  String get yamagandam;

  /// No description provided for @kuligai.
  ///
  /// In en, this message translates to:
  /// **'Kuligai'**
  String get kuligai;

  /// No description provided for @nallaNeram.
  ///
  /// In en, this message translates to:
  /// **'Nalla Neram'**
  String get nallaNeram;

  /// No description provided for @abhijit.
  ///
  /// In en, this message translates to:
  /// **'Abhijit'**
  String get abhijit;

  /// No description provided for @nallaNeramNote.
  ///
  /// In en, this message translates to:
  /// **'Daytime periods free of Rahu Kalam, Yamagandam and Kuligai.'**
  String get nallaNeramNote;

  /// No description provided for @untilTime.
  ///
  /// In en, this message translates to:
  /// **'until {time}'**
  String untilTime(String time);

  /// No description provided for @rahuKalamIn.
  ///
  /// In en, this message translates to:
  /// **'Rahu Kalam starts in {duration}'**
  String rahuKalamIn(String duration);

  /// No description provided for @rahuKalamNow.
  ///
  /// In en, this message translates to:
  /// **'Rahu Kalam now · ends in {duration}'**
  String rahuKalamNow(String duration);

  /// No description provided for @rahuKalamOver.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Rahu Kalam is over'**
  String get rahuKalamOver;

  /// No description provided for @durationHm.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String durationHm(int h, int m);

  /// No description provided for @durationM.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String durationM(int m);

  /// No description provided for @tamilDate.
  ///
  /// In en, this message translates to:
  /// **'{month} {day}, {year}'**
  String tamilDate(String month, int day, String year);

  /// No description provided for @tamilYearLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} year'**
  String tamilYearLabel(String name);

  /// No description provided for @myProfiles.
  ///
  /// In en, this message translates to:
  /// **'My profiles'**
  String get myProfiles;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @noProfilesTitle.
  ///
  /// In en, this message translates to:
  /// **'No profiles yet'**
  String get noProfilesTitle;

  /// No description provided for @noProfilesBody.
  ///
  /// In en, this message translates to:
  /// **'Create your first Jathagam to see it here.'**
  String get noProfilesBody;

  /// No description provided for @newJathagam.
  ///
  /// In en, this message translates to:
  /// **'New Jathagam'**
  String get newJathagam;

  /// No description provided for @poruthamCheck.
  ///
  /// In en, this message translates to:
  /// **'Porutham check'**
  String get poruthamCheck;

  /// No description provided for @changeCity.
  ///
  /// In en, this message translates to:
  /// **'Change city'**
  String get changeCity;

  /// No description provided for @panchangamError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t calculate today\'s Panchangam.'**
  String get panchangamError;

  /// No description provided for @allProfiles.
  ///
  /// In en, this message translates to:
  /// **'All profiles'**
  String get allProfiles;

  /// No description provided for @stepNameGender.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get stepNameGender;

  /// No description provided for @stepDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get stepDateTime;

  /// No description provided for @stepPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get stepPlace;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get nameHint;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get nameRequired;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @timeOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Time of birth'**
  String get timeOfBirth;

  /// No description provided for @am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  /// No description provided for @pm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pm;

  /// No description provided for @timeUnknown.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know the exact time'**
  String get timeUnknown;

  /// No description provided for @timeUnknownWarning.
  ///
  /// In en, this message translates to:
  /// **'Without the birth time, the Lagnam, houses and dasa dates may be wrong. Noon will be used.'**
  String get timeUnknownWarning;

  /// No description provided for @dateOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Please choose a date between 1800 and 2399.'**
  String get dateOutOfRange;

  /// No description provided for @placeOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Place of birth'**
  String get placeOfBirth;

  /// No description provided for @searchCity.
  ///
  /// In en, this message translates to:
  /// **'Search city or town'**
  String get searchCity;

  /// No description provided for @searchCityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Madurai, மதுரை, London'**
  String get searchCityHint;

  /// No description provided for @noCitiesFound.
  ///
  /// In en, this message translates to:
  /// **'No matching places. Try another spelling or enter coordinates.'**
  String get noCitiesFound;

  /// No description provided for @enterCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates manually'**
  String get enterCoordinates;

  /// No description provided for @placeLabel.
  ///
  /// In en, this message translates to:
  /// **'Place name'**
  String get placeLabel;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @latitudeHint.
  ///
  /// In en, this message translates to:
  /// **'−90 to 90 (north positive)'**
  String get latitudeHint;

  /// No description provided for @longitudeHint.
  ///
  /// In en, this message translates to:
  /// **'−180 to 180 (east positive)'**
  String get longitudeHint;

  /// No description provided for @timeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get timeZone;

  /// No description provided for @invalidLatitude.
  ///
  /// In en, this message translates to:
  /// **'Enter a latitude between −90 and 90'**
  String get invalidLatitude;

  /// No description provided for @invalidLongitude.
  ///
  /// In en, this message translates to:
  /// **'Enter a longitude between −180 and 180'**
  String get invalidLongitude;

  /// No description provided for @invalidTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid time zone'**
  String get invalidTimeZone;

  /// No description provided for @placeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please choose a place'**
  String get placeRequired;

  /// No description provided for @utcOffsetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Local time is UTC{offset} on this date. Please confirm it is correct.'**
  String utcOffsetConfirm(String offset);

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save & view Jathagam'**
  String get saveProfile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @newProfile.
  ///
  /// In en, this message translates to:
  /// **'New profile'**
  String get newProfile;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @selectTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Select time zone'**
  String get selectTimeZone;

  /// No description provided for @searchTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Search time zones'**
  String get searchTimeZone;

  /// No description provided for @tabCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get tabCharts;

  /// No description provided for @tabPlanets.
  ///
  /// In en, this message translates to:
  /// **'Planets'**
  String get tabPlanets;

  /// No description provided for @tabDasa.
  ///
  /// In en, this message translates to:
  /// **'Dasa'**
  String get tabDasa;

  /// No description provided for @tabYogam.
  ///
  /// In en, this message translates to:
  /// **'Yogam & Dosham'**
  String get tabYogam;

  /// No description provided for @tabBhava.
  ///
  /// In en, this message translates to:
  /// **'Bhava'**
  String get tabBhava;

  /// No description provided for @tabPalan.
  ///
  /// In en, this message translates to:
  /// **'Palan'**
  String get tabPalan;

  /// No description provided for @raasiChart.
  ///
  /// In en, this message translates to:
  /// **'Raasi'**
  String get raasiChart;

  /// No description provided for @navamsamChart.
  ///
  /// In en, this message translates to:
  /// **'Navamsam'**
  String get navamsamChart;

  /// No description provided for @chartStyle.
  ///
  /// In en, this message translates to:
  /// **'Chart style'**
  String get chartStyle;

  /// No description provided for @southIndian.
  ///
  /// In en, this message translates to:
  /// **'South Indian'**
  String get southIndian;

  /// No description provided for @northIndian.
  ///
  /// In en, this message translates to:
  /// **'North Indian'**
  String get northIndian;

  /// No description provided for @eastIndian.
  ///
  /// In en, this message translates to:
  /// **'East Indian'**
  String get eastIndian;

  /// No description provided for @lagnam.
  ///
  /// In en, this message translates to:
  /// **'Lagnam'**
  String get lagnam;

  /// No description provided for @rasi.
  ///
  /// In en, this message translates to:
  /// **'Rasi'**
  String get rasi;

  /// No description provided for @star.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get star;

  /// No description provided for @padam.
  ///
  /// In en, this message translates to:
  /// **'Padam'**
  String get padam;

  /// No description provided for @planet.
  ///
  /// In en, this message translates to:
  /// **'Planet'**
  String get planet;

  /// No description provided for @degree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get degree;

  /// No description provided for @lord.
  ///
  /// In en, this message translates to:
  /// **'Lord'**
  String get lord;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @retrograde.
  ///
  /// In en, this message translates to:
  /// **'Retrograde'**
  String get retrograde;

  /// No description provided for @combust.
  ///
  /// In en, this message translates to:
  /// **'Combust'**
  String get combust;

  /// No description provided for @exalted.
  ///
  /// In en, this message translates to:
  /// **'Exalted'**
  String get exalted;

  /// No description provided for @debilitated.
  ///
  /// In en, this message translates to:
  /// **'Debilitated'**
  String get debilitated;

  /// No description provided for @ownSign.
  ///
  /// In en, this message translates to:
  /// **'Own sign'**
  String get ownSign;

  /// No description provided for @mahaDasa.
  ///
  /// In en, this message translates to:
  /// **'Maha Dasa'**
  String get mahaDasa;

  /// No description provided for @bhukti.
  ///
  /// In en, this message translates to:
  /// **'Bhukti'**
  String get bhukti;

  /// No description provided for @antharam.
  ///
  /// In en, this message translates to:
  /// **'Antharam'**
  String get antharam;

  /// No description provided for @runningNow.
  ///
  /// In en, this message translates to:
  /// **'Running now'**
  String get runningNow;

  /// No description provided for @dasaBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance at birth: {lord} dasa {years} y {months} m {days} d'**
  String dasaBalance(String lord, int years, int months, int days);

  /// No description provided for @periodRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String periodRange(String start, String end);

  /// No description provided for @dasaOf.
  ///
  /// In en, this message translates to:
  /// **'{lord} dasa'**
  String dasaOf(String lord);

  /// No description provided for @noYogams.
  ///
  /// In en, this message translates to:
  /// **'No classical yogams from this list were found in the chart.'**
  String get noYogams;

  /// No description provided for @yogamsSection.
  ///
  /// In en, this message translates to:
  /// **'Yogams'**
  String get yogamsSection;

  /// No description provided for @doshamsSection.
  ///
  /// In en, this message translates to:
  /// **'Doshams'**
  String get doshamsSection;

  /// No description provided for @noDoshams.
  ///
  /// In en, this message translates to:
  /// **'No doshams from this list were found.'**
  String get noDoshams;

  /// No description provided for @cancelledLabel.
  ///
  /// In en, this message translates to:
  /// **'Cancelled (exception applies)'**
  String get cancelledLabel;

  /// No description provided for @presentLabel.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get presentLabel;

  /// No description provided for @houseN.
  ///
  /// In en, this message translates to:
  /// **'House {n}'**
  String houseN(int n);

  /// No description provided for @occupants.
  ///
  /// In en, this message translates to:
  /// **'Occupants'**
  String get occupants;

  /// No description provided for @noOccupants.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get noOccupants;

  /// No description provided for @bhavaMadhya.
  ///
  /// In en, this message translates to:
  /// **'Madhya'**
  String get bhavaMadhya;

  /// No description provided for @bhavaSandhi.
  ///
  /// In en, this message translates to:
  /// **'Sandhi'**
  String get bhavaSandhi;

  /// No description provided for @bhavaNote.
  ///
  /// In en, this message translates to:
  /// **'Whole-sign houses from the Lagnam. Madhya and sandhi are Sripati (Porphyry-based) values.'**
  String get bhavaNote;

  /// No description provided for @lagnaPalan.
  ///
  /// In en, this message translates to:
  /// **'By Lagnam'**
  String get lagnaPalan;

  /// No description provided for @rasiPalan.
  ///
  /// In en, this message translates to:
  /// **'By Rasi'**
  String get rasiPalan;

  /// No description provided for @nakshatraPalan.
  ///
  /// In en, this message translates to:
  /// **'By Nakshatra'**
  String get nakshatraPalan;

  /// No description provided for @planetInHouse.
  ///
  /// In en, this message translates to:
  /// **'Planets in houses'**
  String get planetInHouse;

  /// No description provided for @padamNote.
  ///
  /// In en, this message translates to:
  /// **'Padam {n}'**
  String padamNote(int n);

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share chart image'**
  String get shareImage;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @deleteProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this profile?'**
  String get deleteProfileTitle;

  /// No description provided for @deleteProfileBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from this device. This cannot be undone.'**
  String deleteProfileBody(String name);

  /// No description provided for @profileDeleted.
  ///
  /// In en, this message translates to:
  /// **'Profile deleted'**
  String get profileDeleted;

  /// No description provided for @profileNotFound.
  ///
  /// In en, this message translates to:
  /// **'This profile no longer exists.'**
  String get profileNotFound;

  /// No description provided for @calculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating your Jathagam…'**
  String get calculating;

  /// No description provided for @ayanamsaValue.
  ///
  /// In en, this message translates to:
  /// **'Ayanamsa {value}'**
  String ayanamsaValue(String value);

  /// No description provided for @utcLabel.
  ///
  /// In en, this message translates to:
  /// **'UTC{offset}'**
  String utcLabel(String offset);

  /// No description provided for @chartCellLabel.
  ///
  /// In en, this message translates to:
  /// **'{sign}: {planets}'**
  String chartCellLabel(String sign, String planets);

  /// No description provided for @chartCellEmpty.
  ///
  /// In en, this message translates to:
  /// **'{sign}: no planets'**
  String chartCellEmpty(String sign);

  /// No description provided for @houseSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'{sign} · house {n}'**
  String houseSheetTitle(String sign, int n);

  /// No description provided for @timeUnknownBanner.
  ///
  /// In en, this message translates to:
  /// **'Birth time unknown — Lagnam and houses are approximate.'**
  String get timeUnknownBanner;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @chooseBride.
  ///
  /// In en, this message translates to:
  /// **'Bride'**
  String get chooseBride;

  /// No description provided for @chooseGroom.
  ///
  /// In en, this message translates to:
  /// **'Groom'**
  String get chooseGroom;

  /// No description provided for @selectProfile.
  ///
  /// In en, this message translates to:
  /// **'Select a profile'**
  String get selectProfile;

  /// No description provided for @createProfile.
  ///
  /// In en, this message translates to:
  /// **'Create new profile'**
  String get createProfile;

  /// No description provided for @matchNow.
  ///
  /// In en, this message translates to:
  /// **'Check porutham'**
  String get matchNow;

  /// No description provided for @poruthamTitle.
  ///
  /// In en, this message translates to:
  /// **'Porutham'**
  String get poruthamTitle;

  /// No description provided for @poruthamResult.
  ///
  /// In en, this message translates to:
  /// **'Matching result'**
  String get poruthamResult;

  /// No description provided for @scoreOutOf.
  ///
  /// In en, this message translates to:
  /// **'{score} / 10'**
  String scoreOutOf(String score);

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @bad.
  ///
  /// In en, this message translates to:
  /// **'Not matching'**
  String get bad;

  /// No description provided for @rajjuWarning.
  ///
  /// In en, this message translates to:
  /// **'Rajju does not match. Traditionally this is treated as a strong warning — please consult an experienced astrologer.'**
  String get rajjuWarning;

  /// No description provided for @sevvaiComparison.
  ///
  /// In en, this message translates to:
  /// **'Sevvai Dosham comparison'**
  String get sevvaiComparison;

  /// No description provided for @sevvaiPresent.
  ///
  /// In en, this message translates to:
  /// **'Sevvai Dosham present'**
  String get sevvaiPresent;

  /// No description provided for @sevvaiCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sevvai Dosham cancelled by an exception'**
  String get sevvaiCancelled;

  /// No description provided for @sevvaiNone.
  ///
  /// In en, this message translates to:
  /// **'No Sevvai Dosham'**
  String get sevvaiNone;

  /// No description provided for @sevvaiBalanced.
  ///
  /// In en, this message translates to:
  /// **'Both charts have the same Sevvai Dosham status, which is traditionally considered balanced.'**
  String get sevvaiBalanced;

  /// No description provided for @sevvaiUnbalanced.
  ///
  /// In en, this message translates to:
  /// **'Only one chart has an active Sevvai Dosham; traditionally this calls for careful consideration.'**
  String get sevvaiUnbalanced;

  /// No description provided for @poruthamDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Porutham is traditional guidance only. Character, understanding and mutual respect matter most.'**
  String get poruthamDisclaimer;

  /// No description provided for @needTwoProfiles.
  ///
  /// In en, this message translates to:
  /// **'Choose both the bride and the groom.'**
  String get needTwoProfiles;

  /// No description provided for @sameProfileError.
  ///
  /// In en, this message translates to:
  /// **'Choose two different profiles.'**
  String get sameProfileError;

  /// No description provided for @sharePorutham.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get sharePorutham;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get tamil;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get themeSystem;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @calculation.
  ///
  /// In en, this message translates to:
  /// **'Calculation'**
  String get calculation;

  /// No description provided for @ayanamsa.
  ///
  /// In en, this message translates to:
  /// **'Ayanamsa'**
  String get ayanamsa;

  /// No description provided for @ayanamsaLahiri.
  ///
  /// In en, this message translates to:
  /// **'Lahiri (Chitrapaksha)'**
  String get ayanamsaLahiri;

  /// No description provided for @ayanamsaRaman.
  ///
  /// In en, this message translates to:
  /// **'Raman'**
  String get ayanamsaRaman;

  /// No description provided for @ayanamsaKp.
  ///
  /// In en, this message translates to:
  /// **'KP (Krishnamurti)'**
  String get ayanamsaKp;

  /// No description provided for @nodeType.
  ///
  /// In en, this message translates to:
  /// **'Rahu / Ketu'**
  String get nodeType;

  /// No description provided for @meanNode.
  ///
  /// In en, this message translates to:
  /// **'Mean node'**
  String get meanNode;

  /// No description provided for @trueNode.
  ///
  /// In en, this message translates to:
  /// **'True node'**
  String get trueNode;

  /// No description provided for @dasaYear.
  ///
  /// In en, this message translates to:
  /// **'Dasa year length'**
  String get dasaYear;

  /// No description provided for @days365.
  ///
  /// In en, this message translates to:
  /// **'365.25 days'**
  String get days365;

  /// No description provided for @days360.
  ///
  /// In en, this message translates to:
  /// **'360 days'**
  String get days360;

  /// No description provided for @defaultCity.
  ///
  /// In en, this message translates to:
  /// **'Panchangam city'**
  String get defaultCity;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get dataSection;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Back up profiles'**
  String get exportBackup;

  /// No description provided for @exportBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Save a JSON file using the share sheet.'**
  String get exportBackupBody;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore profiles'**
  String get importBackup;

  /// No description provided for @importBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Import a Jathagam JSON backup file.'**
  String get importBackupBody;

  /// No description provided for @importedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new profiles found} =1{1 profile restored} other{{count} profiles restored}}'**
  String importedCount(int count);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'That file is not a valid Jathagam backup.'**
  String get importFailed;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Licences'**
  String get licences;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get rateApp;

  /// No description provided for @rateAppBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Please rate Jathagam on your app store.'**
  String get rateAppBody;

  /// No description provided for @logs.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic log'**
  String get logs;

  /// No description provided for @shareLogs.
  ///
  /// In en, this message translates to:
  /// **'Share log'**
  String get shareLogs;

  /// No description provided for @clearLogs.
  ///
  /// In en, this message translates to:
  /// **'Clear log'**
  String get clearLogs;

  /// No description provided for @noLogs.
  ///
  /// In en, this message translates to:
  /// **'The log is empty.'**
  String get noLogs;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Jathagam calculates Tamil horoscopes fully offline. Planetary positions come from the Swiss Ephemeris.'**
  String get aboutBody;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTitle;

  /// No description provided for @creditSwissEph.
  ///
  /// In en, this message translates to:
  /// **'Swiss Ephemeris © Astrodienst AG, Zürich — used under the GNU Affero General Public License v3.'**
  String get creditSwissEph;

  /// No description provided for @creditGeoNames.
  ///
  /// In en, this message translates to:
  /// **'City data © GeoNames (geonames.org), licensed under CC BY 4.0. Modified: filtered and re-indexed.'**
  String get creditGeoNames;

  /// No description provided for @creditFonts.
  ///
  /// In en, this message translates to:
  /// **'Noto Sans Tamil, Noto Serif Tamil and Inter fonts — SIL Open Font License 1.1.'**
  String get creditFonts;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get sourceCode;

  /// No description provided for @sourceCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Jathagam is free software under the GNU AGPL v3. You can get its complete source code at {url}'**
  String sourceCodeBody(String url);

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Jathagam works entirely on your device.\n\n• No account, sign-up or login.\n• No analytics or tracking SDKs.\n• Profiles and settings are stored only in this app\'s private storage.\n• Backups are files that you create and share yourself.\n• The app needs no permissions.\n\nIf advertising is enabled in a build, Google Mobile Ads may process device identifiers after you give consent through the consent form; you can change this choice at any time in Settings.\n\nDeleting the app deletes all of its data.'**
  String get privacyBody;

  /// No description provided for @adsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy choices'**
  String get adsPrivacy;

  /// No description provided for @logSaved.
  ///
  /// In en, this message translates to:
  /// **'Log ready to share'**
  String get logSaved;

  /// No description provided for @consentRequired.
  ///
  /// In en, this message translates to:
  /// **'Your consent choices are needed to show ads.'**
  String get consentRequired;

  /// No description provided for @tapToZoom.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom · tap a house for details'**
  String get tapToZoom;

  /// No description provided for @fullView.
  ///
  /// In en, this message translates to:
  /// **'Full page view'**
  String get fullView;

  /// No description provided for @viewWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'View without saving'**
  String get viewWithoutSaving;

  /// No description provided for @viewJathagam.
  ///
  /// In en, this message translates to:
  /// **'View Jathagam'**
  String get viewJathagam;

  /// No description provided for @quickJathagam.
  ///
  /// In en, this message translates to:
  /// **'Quick Jathagam'**
  String get quickJathagam;

  /// No description provided for @useTheseDetails.
  ///
  /// In en, this message translates to:
  /// **'Use these details'**
  String get useTheseDetails;

  /// No description provided for @enterWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'Enter details (don\'t save)'**
  String get enterWithoutSaving;

  /// No description provided for @enterWithoutSavingBody.
  ///
  /// In en, this message translates to:
  /// **'Used only for this match; nothing is stored.'**
  String get enterWithoutSavingBody;

  /// No description provided for @dasavidhaPorutham.
  ///
  /// In en, this message translates to:
  /// **'Dasavidha Porutham (10 poruthams)'**
  String get dasavidhaPorutham;

  /// No description provided for @nakshatraPorutham.
  ///
  /// In en, this message translates to:
  /// **'Nakshatra Porutham'**
  String get nakshatraPorutham;

  /// No description provided for @nakshatraPoruthamNote.
  ///
  /// In en, this message translates to:
  /// **'Partner stars graded from the ten poruthams: Rajju and Vedhai must match; 7+ is Good, 5+ is Medium. Printed almanac tables can differ slightly.'**
  String get nakshatraPoruthamNote;

  /// No description provided for @starsForBride.
  ///
  /// In en, this message translates to:
  /// **'Groom stars for the bride ({star})'**
  String starsForBride(String star);

  /// No description provided for @starsForGroom.
  ///
  /// In en, this message translates to:
  /// **'Bride stars for the groom ({star})'**
  String starsForGroom(String star);

  /// No description provided for @dasaPorutham.
  ///
  /// In en, this message translates to:
  /// **'Dasa-Bhukti Porutham'**
  String get dasaPorutham;

  /// No description provided for @upcomingDasa.
  ///
  /// In en, this message translates to:
  /// **'Upcoming maha dasas (15 years)'**
  String get upcomingDasa;

  /// No description provided for @noDasaSandhi.
  ///
  /// In en, this message translates to:
  /// **'No dasa sandhi: their maha dasa changes are more than a year apart.'**
  String get noDasaSandhi;

  /// No description provided for @dasaSandhiWarning.
  ///
  /// In en, this message translates to:
  /// **'Dasa sandhi: bride\'s {brideLord} dasa begins {brideDate} and groom\'s {groomLord} dasa begins {groomDate} — within a year of each other.'**
  String dasaSandhiWarning(
    String brideLord,
    String brideDate,
    String groomLord,
    String groomDate,
  );

  /// No description provided for @sameDasaNote.
  ///
  /// In en, this message translates to:
  /// **'Both are running {lord} maha dasa now.'**
  String sameDasaNote(String lord);

  /// No description provided for @dasaPoruthamRule.
  ///
  /// In en, this message translates to:
  /// **'Rule used: maha dasa changes of both within 12 months (dasa sandhi) are avoided; both running the same maha dasa is treated as medium. Traditions differ — awaiting expert review.'**
  String get dasaPoruthamRule;

  /// No description provided for @birthDetails.
  ///
  /// In en, this message translates to:
  /// **'Birth details'**
  String get birthDetails;

  /// No description provided for @birthPanchangam.
  ///
  /// In en, this message translates to:
  /// **'Panchangam at birth'**
  String get birthPanchangam;

  /// No description provided for @dasaBalanceShort.
  ///
  /// In en, this message translates to:
  /// **'Dasa balance (y/m/d)'**
  String get dasaBalanceShort;

  /// No description provided for @weekday.
  ///
  /// In en, this message translates to:
  /// **'Weekday'**
  String get weekday;

  /// No description provided for @tamilDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Tamil date'**
  String get tamilDateLabel;

  /// No description provided for @hora.
  ///
  /// In en, this message translates to:
  /// **'Hora'**
  String get hora;

  /// No description provided for @prasannam.
  ///
  /// In en, this message translates to:
  /// **'Prasannam'**
  String get prasannam;

  /// No description provided for @kpPrasannam.
  ///
  /// In en, this message translates to:
  /// **'KP Prasannam'**
  String get kpPrasannam;

  /// No description provided for @prasnaTime.
  ///
  /// In en, this message translates to:
  /// **'Time of question'**
  String get prasnaTime;

  /// No description provided for @prasnaPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get prasnaPlace;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @chooseArudha.
  ///
  /// In en, this message translates to:
  /// **'Choose the Arudam'**
  String get chooseArudha;

  /// No description provided for @arudhaHelp.
  ///
  /// In en, this message translates to:
  /// **'Ask the person to pick one rasi (or use the rasi you follow for Arudam).'**
  String get arudhaHelp;

  /// No description provided for @castPrasna.
  ///
  /// In en, this message translates to:
  /// **'Cast prasna'**
  String get castPrasna;

  /// No description provided for @prasnaScopeNote.
  ///
  /// In en, this message translates to:
  /// **'Shows the chart of the moment (Udayam), Arudam and Panchangam. Prasna Marga, Ashtamangala and Jamakol interpretations are not included.'**
  String get prasnaScopeNote;

  /// No description provided for @udayam.
  ///
  /// In en, this message translates to:
  /// **'Udayam (rising)'**
  String get udayam;

  /// No description provided for @arudam.
  ///
  /// In en, this message translates to:
  /// **'Arudam'**
  String get arudam;

  /// No description provided for @udayamFromArudam.
  ///
  /// In en, this message translates to:
  /// **'Udayam from Arudam'**
  String get udayamFromArudam;

  /// No description provided for @housesFromArudam.
  ///
  /// In en, this message translates to:
  /// **'Planets counted from Arudam'**
  String get housesFromArudam;

  /// No description provided for @kpNumber.
  ///
  /// In en, this message translates to:
  /// **'Number (1–249)'**
  String get kpNumber;

  /// No description provided for @kpNumberHelp.
  ///
  /// In en, this message translates to:
  /// **'Ask the person to say a number between 1 and 249.'**
  String get kpNumberHelp;

  /// No description provided for @kpNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to 249'**
  String get kpNumberInvalid;

  /// No description provided for @kpQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get kpQuestion;

  /// No description provided for @kpqMarriage.
  ///
  /// In en, this message translates to:
  /// **'Marriage'**
  String get kpqMarriage;

  /// No description provided for @kpqJob.
  ///
  /// In en, this message translates to:
  /// **'Job / career'**
  String get kpqJob;

  /// No description provided for @kpqHealth.
  ///
  /// In en, this message translates to:
  /// **'Recovery from illness'**
  String get kpqHealth;

  /// No description provided for @kpqProperty.
  ///
  /// In en, this message translates to:
  /// **'Property / house'**
  String get kpqProperty;

  /// No description provided for @kpqChild.
  ///
  /// In en, this message translates to:
  /// **'Child birth'**
  String get kpqChild;

  /// No description provided for @kpqTravel.
  ///
  /// In en, this message translates to:
  /// **'Foreign travel'**
  String get kpqTravel;

  /// No description provided for @kpqLitigation.
  ///
  /// In en, this message translates to:
  /// **'Court case'**
  String get kpqLitigation;

  /// No description provided for @kpqEducation.
  ///
  /// In en, this message translates to:
  /// **'Education / exam'**
  String get kpqEducation;

  /// No description provided for @kpScopeNote.
  ///
  /// In en, this message translates to:
  /// **'KP horary with KP ayanamsa and Placidus cusps. The result applies the main-cusp sub-lord rule and is indicative only.'**
  String get kpScopeNote;

  /// No description provided for @kpVerdict.
  ///
  /// In en, this message translates to:
  /// **'Indication'**
  String get kpVerdict;

  /// No description provided for @kpVerdictDetail.
  ///
  /// In en, this message translates to:
  /// **'Cusp {cusp} sub lord is {subLord}; its star lord {starLord} signifies houses {houses}.'**
  String kpVerdictDetail(
    int cusp,
    String subLord,
    String starLord,
    String houses,
  );

  /// No description provided for @kpHouses.
  ///
  /// In en, this message translates to:
  /// **'Favourable houses: {fav} · Adverse: {adv}'**
  String kpHouses(String fav, String adv);

  /// No description provided for @kpHits.
  ///
  /// In en, this message translates to:
  /// **'Signified favourable: {fav} · adverse: {adv}'**
  String kpHits(String fav, String adv);

  /// No description provided for @kpRulingPlanets.
  ///
  /// In en, this message translates to:
  /// **'Ruling planets'**
  String get kpRulingPlanets;

  /// No description provided for @kpDayLord.
  ///
  /// In en, this message translates to:
  /// **'Day lord'**
  String get kpDayLord;

  /// No description provided for @kpMoonStar.
  ///
  /// In en, this message translates to:
  /// **'Moon star lord'**
  String get kpMoonStar;

  /// No description provided for @kpMoonSign.
  ///
  /// In en, this message translates to:
  /// **'Moon sign lord'**
  String get kpMoonSign;

  /// No description provided for @kpLagnaStar.
  ///
  /// In en, this message translates to:
  /// **'Lagna star lord'**
  String get kpLagnaStar;

  /// No description provided for @kpLagnaSign.
  ///
  /// In en, this message translates to:
  /// **'Lagna sign lord'**
  String get kpLagnaSign;

  /// No description provided for @kpCusps.
  ///
  /// In en, this message translates to:
  /// **'Cusps'**
  String get kpCusps;

  /// No description provided for @kpSign.
  ///
  /// In en, this message translates to:
  /// **'Sign lord'**
  String get kpSign;

  /// No description provided for @kpStar.
  ///
  /// In en, this message translates to:
  /// **'Star lord'**
  String get kpStar;

  /// No description provided for @kpSub.
  ///
  /// In en, this message translates to:
  /// **'Sub lord'**
  String get kpSub;

  /// No description provided for @kpHouse.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get kpHouse;

  /// No description provided for @kpSignificators.
  ///
  /// In en, this message translates to:
  /// **'House significators'**
  String get kpSignificators;

  /// No description provided for @kpSignificatorsNote.
  ///
  /// In en, this message translates to:
  /// **'A: planets in the star of occupants · B: occupants · C: planets in the star of the house lord · D: house lord.'**
  String get kpSignificatorsNote;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Prasannam tools'**
  String get tools;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
