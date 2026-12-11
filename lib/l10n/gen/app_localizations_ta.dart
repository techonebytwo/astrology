// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'ஜாதகம்';

  @override
  String get ok => 'சரி';

  @override
  String get cancel => 'ரத்து';

  @override
  String get save => 'சேமி';

  @override
  String get delete => 'நீக்கு';

  @override
  String get edit => 'திருத்து';

  @override
  String get share => 'பகிர்';

  @override
  String get retry => 'மீண்டும் முயல்க';

  @override
  String get close => 'மூடு';

  @override
  String get next => 'அடுத்து';

  @override
  String get back => 'பின்செல்';

  @override
  String get skip => 'தவிர்';

  @override
  String get getStarted => 'தொடங்குவோம்';

  @override
  String get loading => 'ஏற்றுகிறது…';

  @override
  String get errorTitle => 'ஏதோ தவறு நேர்ந்தது';

  @override
  String get errorBody =>
      'மீண்டும் முயலுங்கள். தொடர்ந்து நடந்தால், அமைப்புகள் → பற்றி பகுதியில் உள்ள பதிவைப் பகிருங்கள்.';

  @override
  String get disclaimer =>
      'ஜோதிடம் ஒரு பாரம்பரிய நம்பிக்கை முறை; வழிகாட்டுதலுக்காக மட்டுமே பயன்படுத்துங்கள்.';

  @override
  String get notReviewedNote =>
      'இந்த உரை தமிழ் ஆசிரியரின் சரிபார்ப்புக்காகக் காத்திருக்கிறது.';

  @override
  String get onbTitle1 => 'உங்கள் ஜாதகம், அழகாக';

  @override
  String get onbBody1 =>
      'இராசி, நவாம்சக் கட்டங்கள், கிரக நிலைகள், தசா புக்திகள், யோகங்கள் — சுவிஸ் எபிமெரிஸ் கொண்டு துல்லியமாகக் கணிக்கப்படுகின்றன.';

  @override
  String get onbTitle2 => 'ஒரு நொடியில் பொருத்தம்';

  @override
  String get onbBody2 =>
      'இரண்டு ஜாதகங்களுக்கு இடையிலான பத்துப் பொருத்தங்களையும் தெளிவான விளக்கங்களுடன் பாருங்கள்.';

  @override
  String get onbTitle3 => 'உங்கள் தனியுரிமை முதன்மை';

  @override
  String get onbBody3 =>
      'பதிவு தேவையில்லை, இணையம் தேவையில்லை. உங்கள் விவரங்கள் இந்தக் கைபேசியை விட்டு வெளியேறாது.';

  @override
  String get chooseLanguage => 'மொழியைத் தேர்ந்தெடுங்கள்';

  @override
  String get chooseCity => 'உங்கள் ஊரைத் தேர்ந்தெடுங்கள்';

  @override
  String get chooseCityBody =>
      'இன்றைய பஞ்சாங்கத்திற்கு — சூரிய உதயம், இராகு காலம் முதலியன — இது பயன்படும். பின்னர் மாற்றலாம்.';

  @override
  String get greetingMorning => 'காலை வணக்கம்';

  @override
  String get greetingAfternoon => 'மதிய வணக்கம்';

  @override
  String get greetingEvening => 'மாலை வணக்கம்';

  @override
  String get todayPanchangam => 'இன்றைய பஞ்சாங்கம்';

  @override
  String get tithi => 'திதி';

  @override
  String get nakshatra => 'நட்சத்திரம்';

  @override
  String get yogam => 'யோகம்';

  @override
  String get karanam => 'கரணம்';

  @override
  String get sunrise => 'சூரிய உதயம்';

  @override
  String get sunset => 'சூரிய அஸ்தமனம்';

  @override
  String get rahuKalam => 'இராகு காலம்';

  @override
  String get yamagandam => 'எமகண்டம்';

  @override
  String get kuligai => 'குளிகை';

  @override
  String get nallaNeram => 'நல்ல நேரம்';

  @override
  String get abhijit => 'அபிஜித்';

  @override
  String get nallaNeramNote =>
      'இராகு காலம், எமகண்டம், குளிகை இல்லாத பகல் நேரங்கள்.';

  @override
  String untilTime(String time) {
    return '$time வரை';
  }

  @override
  String rahuKalamIn(String duration) {
    return 'இராகு காலம் தொடங்க $duration';
  }

  @override
  String rahuKalamNow(String duration) {
    return 'இப்போது இராகு காலம் · முடிய $duration';
  }

  @override
  String get rahuKalamOver => 'இன்றைய இராகு காலம் முடிந்துவிட்டது';

  @override
  String durationHm(int h, int m) {
    return '$h மணி $m நிமிடம்';
  }

  @override
  String durationM(int m) {
    return '$m நிமிடம்';
  }

  @override
  String tamilDate(String month, int day, String year) {
    return '$year $month $day';
  }

  @override
  String tamilYearLabel(String name) {
    return '$name ஆண்டு';
  }

  @override
  String get myProfiles => 'என் ஜாதகங்கள்';

  @override
  String get seeAll => 'அனைத்தும்';

  @override
  String get noProfilesTitle => 'இன்னும் ஜாதகம் இல்லை';

  @override
  String get noProfilesBody =>
      'உங்கள் முதல் ஜாதகத்தை உருவாக்குங்கள்; அது இங்கே தோன்றும்.';

  @override
  String get newJathagam => 'புதிய ஜாதகம்';

  @override
  String get poruthamCheck => 'பொருத்தம் பார்';

  @override
  String get changeCity => 'ஊரை மாற்று';

  @override
  String get panchangamError => 'இன்றைய பஞ்சாங்கத்தைக் கணிக்க இயலவில்லை.';

  @override
  String get allProfiles => 'அனைத்து ஜாதகங்கள்';

  @override
  String get stepNameGender => 'பெயர்';

  @override
  String get stepDateTime => 'தேதி & நேரம்';

  @override
  String get stepPlace => 'இடம்';

  @override
  String get name => 'பெயர்';

  @override
  String get nameHint => 'முழுப் பெயர்';

  @override
  String get nameRequired => 'பெயரை உள்ளிடுங்கள்';

  @override
  String get gender => 'பாலினம்';

  @override
  String get male => 'ஆண்';

  @override
  String get female => 'பெண்';

  @override
  String get other => 'மற்றவை';

  @override
  String get dateOfBirth => 'பிறந்த தேதி';

  @override
  String get timeOfBirth => 'பிறந்த நேரம்';

  @override
  String get am => 'முற்பகல்';

  @override
  String get pm => 'பிற்பகல்';

  @override
  String get timeUnknown => 'சரியான நேரம் தெரியாது';

  @override
  String get timeUnknownWarning =>
      'பிறந்த நேரம் இல்லாமல் லக்னம், பாவங்கள், தசா தேதிகள் தவறாக இருக்கலாம். நண்பகல் 12 மணி பயன்படுத்தப்படும்.';

  @override
  String get dateOutOfRange =>
      '1800 முதல் 2399 வரையிலான தேதியைத் தேர்ந்தெடுங்கள்.';

  @override
  String get placeOfBirth => 'பிறந்த இடம்';

  @override
  String get searchCity => 'ஊர் அல்லது நகரத்தைத் தேடுங்கள்';

  @override
  String get searchCityHint => 'எ.கா. மதுரை, Madurai, London';

  @override
  String get noCitiesFound =>
      'பொருந்தும் இடம் இல்லை. வேறு எழுத்துக்கூட்டலில் தேடுங்கள் அல்லது ஆயத்தொலைவுகளை உள்ளிடுங்கள்.';

  @override
  String get enterCoordinates => 'ஆயத்தொலைவுகளை நேரடியாக உள்ளிடு';

  @override
  String get placeLabel => 'இடத்தின் பெயர்';

  @override
  String get latitude => 'அட்சரேகை';

  @override
  String get longitude => 'தீர்க்கரேகை';

  @override
  String get latitudeHint => '−90 முதல் 90 வரை (வடக்கு நேர்மறை)';

  @override
  String get longitudeHint => '−180 முதல் 180 வரை (கிழக்கு நேர்மறை)';

  @override
  String get timeZone => 'நேர மண்டலம்';

  @override
  String get invalidLatitude => '−90 முதல் 90 வரையிலான அட்சரேகையை உள்ளிடுங்கள்';

  @override
  String get invalidLongitude =>
      '−180 முதல் 180 வரையிலான தீர்க்கரேகையை உள்ளிடுங்கள்';

  @override
  String get invalidTimeZone => 'சரியான நேர மண்டலத்தைத் தேர்ந்தெடுங்கள்';

  @override
  String get placeRequired => 'இடத்தைத் தேர்ந்தெடுங்கள்';

  @override
  String utcOffsetConfirm(String offset) {
    return 'இந்தத் தேதியில் உள்ளூர் நேரம் UTC$offset. இது சரியா எனச் சரிபாருங்கள்.';
  }

  @override
  String get saveProfile => 'சேமித்து ஜாதகம் பார்';

  @override
  String get editProfile => 'விவரங்களைத் திருத்து';

  @override
  String get newProfile => 'புதிய ஜாதகம்';

  @override
  String get profileSaved => 'சேமிக்கப்பட்டது';

  @override
  String get selectTimeZone => 'நேர மண்டலத்தைத் தேர்ந்தெடு';

  @override
  String get searchTimeZone => 'நேர மண்டலங்களைத் தேடு';

  @override
  String get tabCharts => 'கட்டங்கள்';

  @override
  String get tabPlanets => 'கிரகங்கள்';

  @override
  String get tabDasa => 'தசை';

  @override
  String get tabYogam => 'யோகம் & தோஷம்';

  @override
  String get tabBhava => 'பாவம்';

  @override
  String get tabPalan => 'பலன்';

  @override
  String get raasiChart => 'இராசி';

  @override
  String get navamsamChart => 'நவாம்சம்';

  @override
  String get chartStyle => 'கட்ட முறை';

  @override
  String get southIndian => 'தென்னிந்திய';

  @override
  String get northIndian => 'வட இந்திய';

  @override
  String get eastIndian => 'கிழக்கிந்திய';

  @override
  String get lagnam => 'லக்னம்';

  @override
  String get rasi => 'இராசி';

  @override
  String get star => 'நட்சத்திரம்';

  @override
  String get padam => 'பாதம்';

  @override
  String get planet => 'கிரகம்';

  @override
  String get degree => 'பாகை';

  @override
  String get lord => 'அதிபதி';

  @override
  String get status => 'நிலை';

  @override
  String get retrograde => 'வக்கிரம்';

  @override
  String get combust => 'அஸ்தங்கம்';

  @override
  String get exalted => 'உச்சம்';

  @override
  String get debilitated => 'நீசம்';

  @override
  String get ownSign => 'ஆட்சி';

  @override
  String get mahaDasa => 'மகா தசை';

  @override
  String get bhukti => 'புக்தி';

  @override
  String get antharam => 'அந்தரம்';

  @override
  String get runningNow => 'தற்போது நடப்பது';

  @override
  String dasaBalance(String lord, int years, int months, int days) {
    return 'பிறப்பில் இருப்பு: $lord தசை $years வ $months மா $days நா';
  }

  @override
  String periodRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String dasaOf(String lord) {
    return '$lord தசை';
  }

  @override
  String get noYogams =>
      'இந்தப் பட்டியலில் உள்ள யோகங்கள் இந்த ஜாதகத்தில் காணப்படவில்லை.';

  @override
  String get yogamsSection => 'யோகங்கள்';

  @override
  String get doshamsSection => 'தோஷங்கள்';

  @override
  String get noDoshams => 'இந்தப் பட்டியலில் உள்ள தோஷங்கள் காணப்படவில்லை.';

  @override
  String get cancelledLabel => 'நிவர்த்தி (விதிவிலக்கு பொருந்துகிறது)';

  @override
  String get presentLabel => 'உள்ளது';

  @override
  String houseN(int n) {
    return '$n-ஆம் பாவம்';
  }

  @override
  String get occupants => 'உள்ள கிரகங்கள்';

  @override
  String get noOccupants => 'கிரகம் இல்லை';

  @override
  String get bhavaMadhya => 'மத்தியம்';

  @override
  String get bhavaSandhi => 'சந்தி';

  @override
  String get bhavaNote =>
      'லக்னத்திலிருந்து முழு இராசி பாவங்கள். மத்தியம், சந்தி ஆகியவை ஸ்ரீபதி முறைப்படி.';

  @override
  String get lagnaPalan => 'லக்ன பலன்';

  @override
  String get rasiPalan => 'இராசி பலன்';

  @override
  String get nakshatraPalan => 'நட்சத்திர பலன்';

  @override
  String get planetInHouse => 'பாவங்களில் கிரகங்கள்';

  @override
  String padamNote(int n) {
    return '$n-ஆம் பாதம்';
  }

  @override
  String get shareImage => 'கட்டப் படத்தைப் பகிர்';

  @override
  String get exportPdf => 'PDF ஆக சேமி';

  @override
  String get deleteProfileTitle => 'இந்த ஜாதகத்தை நீக்கவா?';

  @override
  String deleteProfileBody(String name) {
    return '$name இந்தக் கைபேசியிலிருந்து நீக்கப்படும். இதைத் திரும்பப் பெற இயலாது.';
  }

  @override
  String get profileDeleted => 'நீக்கப்பட்டது';

  @override
  String get profileNotFound => 'இந்த ஜாதகம் இப்போது இல்லை.';

  @override
  String get calculating => 'உங்கள் ஜாதகம் கணிக்கப்படுகிறது…';

  @override
  String ayanamsaValue(String value) {
    return 'அயனாம்சம் $value';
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
    return '$sign: கிரகம் இல்லை';
  }

  @override
  String houseSheetTitle(String sign, int n) {
    return '$sign · $n-ஆம் பாவம்';
  }

  @override
  String get timeUnknownBanner =>
      'பிறந்த நேரம் தெரியாது — லக்னமும் பாவங்களும் தோராயமானவை.';

  @override
  String get moreActions => 'மேலும்';

  @override
  String get chooseBride => 'மணமகள்';

  @override
  String get chooseGroom => 'மணமகன்';

  @override
  String get selectProfile => 'ஜாதகத்தைத் தேர்ந்தெடு';

  @override
  String get createProfile => 'புதிய ஜாதகம் உருவாக்கு';

  @override
  String get matchNow => 'பொருத்தம் பார்';

  @override
  String get poruthamTitle => 'பொருத்தம்';

  @override
  String get poruthamResult => 'பொருத்த முடிவு';

  @override
  String scoreOutOf(String score) {
    return '$score / 10';
  }

  @override
  String get good => 'உத்தமம்';

  @override
  String get medium => 'மத்திமம்';

  @override
  String get bad => 'பொருந்தாது';

  @override
  String get rajjuWarning =>
      'இரஜ்ஜுப் பொருத்தம் இல்லை. பாரம்பரியமாக இது முக்கிய எச்சரிக்கையாகக் கருதப்படுகிறது — அனுபவமுள்ள ஜோதிடரை அணுகுங்கள்.';

  @override
  String get sevvaiComparison => 'செவ்வாய் தோஷ ஒப்பீடு';

  @override
  String get sevvaiPresent => 'செவ்வாய் தோஷம் உள்ளது';

  @override
  String get sevvaiCancelled => 'விதிவிலக்கால் செவ்வாய் தோஷம் நிவர்த்தி';

  @override
  String get sevvaiNone => 'செவ்வாய் தோஷம் இல்லை';

  @override
  String get sevvaiBalanced =>
      'இருவரின் ஜாதகத்திலும் செவ்வாய் தோஷ நிலை ஒன்றாக உள்ளது; இது சமமாகக் கருதப்படுகிறது.';

  @override
  String get sevvaiUnbalanced =>
      'ஒருவரின் ஜாதகத்தில் மட்டும் செவ்வாய் தோஷம் உள்ளது; இதைக் கவனமாக ஆராய வேண்டும்.';

  @override
  String get poruthamDisclaimer =>
      'பொருத்தம் ஒரு பாரம்பரிய வழிகாட்டுதல் மட்டுமே. குணமும் புரிதலும் பரஸ்பர மரியாதையுமே முக்கியம்.';

  @override
  String get needTwoProfiles => 'மணமகள், மணமகன் இருவரையும் தேர்ந்தெடுங்கள்.';

  @override
  String get sameProfileError => 'இரண்டு வெவ்வேறு ஜாதகங்களைத் தேர்ந்தெடுங்கள்.';

  @override
  String get sharePorutham => 'முடிவைப் பகிர்';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get language => 'மொழி';

  @override
  String get tamil => 'தமிழ்';

  @override
  String get english => 'English';

  @override
  String get theme => 'தோற்றம்';

  @override
  String get themeSystem => 'கைபேசி அமைப்பைப் பின்பற்று';

  @override
  String get themeDark => 'இருள்';

  @override
  String get themeLight => 'ஒளி';

  @override
  String get calculation => 'கணிப்பு';

  @override
  String get ayanamsa => 'அயனாம்சம்';

  @override
  String get ayanamsaLahiri => 'லஹிரி (சித்திரபக்ஷ)';

  @override
  String get ayanamsaRaman => 'இராமன்';

  @override
  String get ayanamsaKp => 'கே.பி. (கிருஷ்ணமூர்த்தி)';

  @override
  String get nodeType => 'இராகு / கேது';

  @override
  String get meanNode => 'சராசரி நிலை';

  @override
  String get trueNode => 'உண்மை நிலை';

  @override
  String get dasaYear => 'தசா ஆண்டு அளவு';

  @override
  String get days365 => '365.25 நாட்கள்';

  @override
  String get days360 => '360 நாட்கள்';

  @override
  String get defaultCity => 'பஞ்சாங்க ஊர்';

  @override
  String get appearance => 'தோற்ற அமைப்பு';

  @override
  String get dataSection => 'உங்கள் தரவு';

  @override
  String get exportBackup => 'ஜாதகங்களைக் காப்புப் பிரதி எடு';

  @override
  String get exportBackupBody => 'பகிர்வு மூலம் JSON கோப்பாகச் சேமிக்கவும்.';

  @override
  String get importBackup => 'ஜாதகங்களை மீட்டெடு';

  @override
  String get importBackupBody =>
      'ஜாதகம் JSON காப்புக் கோப்பை இறக்குமதி செய்யவும்.';

  @override
  String importedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஜாதகங்கள் மீட்டெடுக்கப்பட்டன',
      one: '1 ஜாதகம் மீட்டெடுக்கப்பட்டது',
      zero: 'புதிய ஜாதகம் எதுவும் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get importFailed => 'இது சரியான ஜாதகம் காப்புக் கோப்பு அல்ல.';

  @override
  String get about => 'பற்றி';

  @override
  String version(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get licences => 'உரிமங்கள்';

  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get rateApp => 'செயலியை மதிப்பிடுங்கள்';

  @override
  String get rateAppBody =>
      'நன்றி! உங்கள் செயலிக் கடையில் ஜாதகத்தை மதிப்பிடுங்கள்.';

  @override
  String get logs => 'பிழைப் பதிவு';

  @override
  String get shareLogs => 'பதிவைப் பகிர்';

  @override
  String get clearLogs => 'பதிவை அழி';

  @override
  String get noLogs => 'பதிவு காலியாக உள்ளது.';

  @override
  String get aboutBody =>
      'ஜாதகம் செயலி இணையம் இல்லாமலேயே தமிழ் ஜாதகங்களைக் கணிக்கிறது. கிரக நிலைகள் சுவிஸ் எபிமெரிஸ் மூலம் பெறப்படுகின்றன.';

  @override
  String get creditsTitle => 'நன்றியுரை';

  @override
  String get creditSwissEph =>
      'Swiss Ephemeris © Astrodienst AG, Zürich — GNU Affero General Public License v3 உரிமத்தின் கீழ் பயன்படுத்தப்படுகிறது.';

  @override
  String get creditGeoNames =>
      'நகரத் தரவு © GeoNames (geonames.org), CC BY 4.0 உரிமம். மாற்றம்: வடிகட்டி மீள் அட்டவணைப்படுத்தப்பட்டது.';

  @override
  String get creditFonts =>
      'Noto Sans Tamil, Noto Serif Tamil, Inter எழுத்துருக்கள் — SIL Open Font License 1.1.';

  @override
  String get sourceCode => 'மூலக் குறியீடு';

  @override
  String sourceCodeBody(String url) {
    return 'ஜாதகம் GNU AGPL v3 உரிமத்தின் கீழ் வெளியிடப்பட்ட கட்டற்ற மென்பொருள். இதன் முழு மூலக் குறியீட்டை $url இல் பெறலாம்';
  }

  @override
  String get linkCopied => 'இணைப்பு நகலெடுக்கப்பட்டது';

  @override
  String get privacyBody =>
      'ஜாதகம் செயலி முழுவதும் உங்கள் கைபேசியிலேயே இயங்குகிறது.\n\n• கணக்கு, பதிவு, உள்நுழைவு எதுவும் இல்லை.\n• பகுப்பாய்வு அல்லது கண்காணிப்பு மென்பொருள் இல்லை.\n• ஜாதகங்களும் அமைப்புகளும் இந்தச் செயலியின் தனிச் சேமிப்பில் மட்டுமே உள்ளன.\n• காப்புப் பிரதிகள் நீங்களே உருவாக்கிப் பகிரும் கோப்புகள்.\n• செயலிக்கு எந்த அனுமதியும் தேவையில்லை.\n\nவிளம்பரங்கள் இயக்கப்பட்ட பதிப்பில், நீங்கள் ஒப்புதல் படிவத்தில் சம்மதம் அளித்த பிறகே Google Mobile Ads சாதன அடையாளங்களைச் செயலாக்கக்கூடும்; இந்தத் தேர்வை அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.\n\nசெயலியை நீக்கினால் அதன் எல்லாத் தரவும் நீங்கிவிடும்.';

  @override
  String get adsPrivacy => 'விளம்பரத் தனியுரிமைத் தேர்வுகள்';

  @override
  String get logSaved => 'பதிவு பகிரத் தயார்';

  @override
  String get consentRequired =>
      'விளம்பரங்களைக் காட்ட உங்கள் ஒப்புதல் தேர்வுகள் தேவை.';

  @override
  String get tapToZoom =>
      'பெரிதாக்க இரு விரல்களால் விரிக்கவும் · விவரங்களுக்கு கட்டத்தைத் தட்டவும்';

  @override
  String get fullView => 'முழுப் பக்கக் காட்சி';

  @override
  String get viewWithoutSaving => 'சேமிக்காமல் பார்';

  @override
  String get viewJathagam => 'ஜாதகம் பார்';

  @override
  String get quickJathagam => 'உடனடி ஜாதகம்';

  @override
  String get useTheseDetails => 'இந்த விவரங்களைப் பயன்படுத்து';

  @override
  String get enterWithoutSaving => 'விவரங்களை உள்ளிடு (சேமிக்க வேண்டாம்)';

  @override
  String get enterWithoutSavingBody =>
      'இந்தப் பொருத்தத்திற்கு மட்டும்; எதுவும் சேமிக்கப்படாது.';

  @override
  String get dasavidhaPorutham => 'தசவிதப் பொருத்தம் (10 பொருத்தங்கள்)';

  @override
  String get nakshatraPorutham => 'நட்சத்திரப் பொருத்தம்';

  @override
  String get nakshatraPoruthamNote =>
      'பத்துப் பொருத்தங்களின் அடிப்படையில் தரப்படுத்தப்பட்டது: இரஜ்ஜு, வேதை பொருந்த வேண்டும்; 7+ உத்தமம், 5+ மத்திமம். பஞ்சாங்க அட்டவணைகள் சிறிது வேறுபடலாம்.';

  @override
  String starsForBride(String star) {
    return 'மணமகளுக்கு ($star) ஏற்ற மணமகன் நட்சத்திரங்கள்';
  }

  @override
  String starsForGroom(String star) {
    return 'மணமகனுக்கு ($star) ஏற்ற மணமகள் நட்சத்திரங்கள்';
  }

  @override
  String get dasaPorutham => 'தசா புக்திப் பொருத்தம்';

  @override
  String get upcomingDasa => 'வரவிருக்கும் மகா தசைகள் (15 ஆண்டுகள்)';

  @override
  String get noDasaSandhi =>
      'தசா சந்தி இல்லை: இருவரின் மகா தசை மாற்றங்களுக்கிடையே ஓராண்டுக்கு மேல் இடைவெளி உள்ளது.';

  @override
  String dasaSandhiWarning(
    String brideLord,
    String brideDate,
    String groomLord,
    String groomDate,
  ) {
    return 'தசா சந்தி: மணமகளுக்கு $brideLord தசை $brideDate அன்றும், மணமகனுக்கு $groomLord தசை $groomDate அன்றும் தொடங்குகிறது — ஓராண்டுக்குள்.';
  }

  @override
  String sameDasaNote(String lord) {
    return 'இருவருக்கும் தற்போது $lord மகா தசை நடக்கிறது.';
  }

  @override
  String get dasaPoruthamRule =>
      'பயன்படுத்திய விதி: இருவரின் மகா தசை மாற்றங்கள் 12 மாதங்களுக்குள் வருவது (தசா சந்தி) தவிர்க்கப்படுகிறது; இருவருக்கும் ஒரே மகா தசை நடப்பது மத்திமம். மரபுகள் வேறுபடும் — நிபுணர் சரிபார்ப்புக்குக் காத்திருக்கிறது.';

  @override
  String get birthDetails => 'பிறப்பு விவரங்கள்';

  @override
  String get birthPanchangam => 'பிறந்த நேரப் பஞ்சாங்கம்';

  @override
  String get dasaBalanceShort => 'தசா இருப்பு (வ/மா/நா)';

  @override
  String get weekday => 'கிழமை';

  @override
  String get tamilDateLabel => 'தமிழ்த் தேதி';

  @override
  String get hora => 'ஓரை';

  @override
  String get prasannam => 'பிரசன்னம்';

  @override
  String get kpPrasannam => 'கே.பி. பிரசன்னம்';

  @override
  String get prasnaTime => 'கேள்வி நேரம்';

  @override
  String get prasnaPlace => 'இடம்';

  @override
  String get now => 'இப்போது';

  @override
  String get chooseArudha => 'ஆரூடத்தைத் தேர்ந்தெடு';

  @override
  String get arudhaHelp =>
      'கேட்பவரை ஒரு இராசியைத் தொடச் சொல்லுங்கள் (அல்லது நீங்கள் பின்பற்றும் ஆரூட இராசியைத் தேர்ந்தெடுங்கள்).';

  @override
  String get castPrasna => 'பிரசன்னம் பார்';

  @override
  String get prasnaScopeNote =>
      'கேள்வி நேரக் கட்டம் (உதயம்), ஆரூடம், பஞ்சாங்கம் ஆகியவை மட்டும். பிரசன்ன மார்க்கம், அஷ்டமங்கலம், ஜாமக்கோள் பலன்கள் சேர்க்கப்படவில்லை.';

  @override
  String get udayam => 'உதயம்';

  @override
  String get arudam => 'ஆரூடம்';

  @override
  String get udayamFromArudam => 'ஆரூடத்திலிருந்து உதயம்';

  @override
  String get housesFromArudam => 'ஆரூடத்திலிருந்து கிரக நிலைகள்';

  @override
  String get kpNumber => 'எண் (1–249)';

  @override
  String get kpNumberHelp =>
      'கேட்பவரை 1 முதல் 249 வரை ஓர் எண்ணைச் சொல்லச் சொல்லுங்கள்.';

  @override
  String get kpNumberInvalid => '1 முதல் 249 வரையிலான எண்ணை உள்ளிடுங்கள்';

  @override
  String get kpQuestion => 'கேள்வி';

  @override
  String get kpqMarriage => 'திருமணம்';

  @override
  String get kpqJob => 'வேலை / தொழில்';

  @override
  String get kpqHealth => 'நோயிலிருந்து குணம்';

  @override
  String get kpqProperty => 'சொத்து / வீடு';

  @override
  String get kpqChild => 'குழந்தைப் பேறு';

  @override
  String get kpqTravel => 'வெளிநாட்டுப் பயணம்';

  @override
  String get kpqLitigation => 'வழக்கு';

  @override
  String get kpqEducation => 'கல்வி / தேர்வு';

  @override
  String get kpScopeNote =>
      'கே.பி. அயனாம்சம், பிளாசிடஸ் பாவங்களுடன் கே.பி. பிரசன்னம். முடிவு முதன்மை பாவ உப-அதிபதி விதியின்படி; வழிகாட்டுதல் மட்டுமே.';

  @override
  String get kpVerdict => 'குறிப்பு';

  @override
  String kpVerdictDetail(
    int cusp,
    String subLord,
    String starLord,
    String houses,
  ) {
    return '$cusp-ஆம் பாவ உப-அதிபதி $subLord; அதன் நட்சத்திர அதிபதி $starLord குறிக்கும் பாவங்கள்: $houses.';
  }

  @override
  String kpHouses(String fav, String adv) {
    return 'சாதக பாவங்கள்: $fav · பாதக பாவங்கள்: $adv';
  }

  @override
  String kpHits(String fav, String adv) {
    return 'குறிக்கப்படும் சாதகம்: $fav · பாதகம்: $adv';
  }

  @override
  String get kpRulingPlanets => 'ஆளும் கிரகங்கள்';

  @override
  String get kpDayLord => 'கிழமை அதிபதி';

  @override
  String get kpMoonStar => 'சந்திரன் நட்சத்திர அதிபதி';

  @override
  String get kpMoonSign => 'சந்திரன் இராசி அதிபதி';

  @override
  String get kpLagnaStar => 'லக்ன நட்சத்திர அதிபதி';

  @override
  String get kpLagnaSign => 'லக்ன இராசி அதிபதி';

  @override
  String get kpCusps => 'பாவ ஆரம்பங்கள்';

  @override
  String get kpSign => 'இராசி அ.';

  @override
  String get kpStar => 'நட். அ.';

  @override
  String get kpSub => 'உப அ.';

  @override
  String get kpHouse => 'பாவம்';

  @override
  String get kpSignificators => 'பாவக் குறிகாட்டிகள்';

  @override
  String get kpSignificatorsNote =>
      'A: பாவத்தில் உள்ள கிரகங்களின் நட்சத்திரத்தில் உள்ளவை · B: பாவத்தில் உள்ளவை · C: பாவாதிபதியின் நட்சத்திரத்தில் உள்ளவை · D: பாவாதிபதி.';

  @override
  String get tools => 'பிரசன்னக் கருவிகள்';
}
