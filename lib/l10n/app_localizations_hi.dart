// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'पारिवारिक आदतें';

  @override
  String get today => 'आज';

  @override
  String doneToday(int done, int total) {
    return 'आज $total में से $done पूरे';
  }

  @override
  String get allDoneToday => 'आज के सब काम पूरे';

  @override
  String get familyWeek => 'परिवार का सप्ताह';

  @override
  String checkInsProgress(int done, int total) {
    return '$total में से $done चेक-इन';
  }

  @override
  String get myHabits => 'मेरी आदतें';

  @override
  String get familyHabits => 'परिवार की आदतें';

  @override
  String get familyHabitTag => 'परिवार की आदत';

  @override
  String get checkInForFamily => 'पूरे परिवार के लिए चेक-इन करें';

  @override
  String familyCheckedIn(String name, String habit) {
    return '$name ने पूरे परिवार के लिए “$habit” चेक-इन किया';
  }

  @override
  String habitAdded(String habit) {
    return 'नई आदत: $habit';
  }

  @override
  String addHabitFor(String name) {
    return '$name के लिए आदत जोड़ें';
  }

  @override
  String childDayHint(String name) {
    return 'आप $name का दिन देख रहे हैं। यहाँ जोड़ी गई आदतें सिर्फ़ $name की होंगी।';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
      zero: 'अभी कोई सिलसिला नहीं',
    );
    return '$_temp0';
  }

  @override
  String weekTarget(int done, int target) {
    return 'इस सप्ताह $done/$target';
  }

  @override
  String get categories => 'श्रेणियाँ';

  @override
  String get language => 'भाषा';

  @override
  String get phoneLanguage => 'फ़ोन की भाषा';

  @override
  String get appearance => 'हल्का या गहरा';

  @override
  String get phoneAppearance => 'फ़ोन जैसा';

  @override
  String get lightMode => 'हल्का';

  @override
  String get darkMode => 'गहरा';

  @override
  String get parent => 'माता-पिता';

  @override
  String get child => 'बच्चा';

  @override
  String get switchProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get catArt => 'कला और रचनात्मकता';

  @override
  String get catStudy => 'पढ़ाई';

  @override
  String get catSport => 'खेल-कूद';

  @override
  String get catFinance => 'पैसा';

  @override
  String get catHealth => 'सेहत';

  @override
  String get catWork => 'काम';

  @override
  String get catNutrition => 'पोषण';

  @override
  String get catHomeTasks => 'घर के काम';

  @override
  String get catOutdoor => 'बाहर की गतिविधियाँ';

  @override
  String get catFamilyTime => 'परिवार के साथ समय';

  @override
  String get catSleep => 'नींद';

  @override
  String get catSelfCare => 'सेल्फ-केयर और साफ़-सफ़ाई';

  @override
  String get welcomeTitle => 'मिलकर अच्छी आदतें बनाएँ';

  @override
  String get welcomeBody =>
      'अपनी आदतें ट्रैक करें, बच्चों की आदतों में उनकी मदद करें, और परिवार की पट्टी भरते देखें।';

  @override
  String get imParent => 'मैं माता-पिता हूँ';

  @override
  String get joinWithCode => 'कोड से जुड़ें';

  @override
  String get tryDemo => 'नमूना परिवार आज़माएँ';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get createAccount => 'खाता बनाएँ';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String passwordResetSent(String email) {
    return 'हमने पासवर्ड रीसेट करने का लिंक $email पर भेज दिया है।';
  }

  @override
  String get haveAccount => 'मेरा खाता पहले से है';

  @override
  String get newHere => 'मैं नया हूँ';

  @override
  String get errWrongPassword => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get errEmailInUse =>
      'इस ईमेल से पहले से एक खाता है। उसमें साइन इन करें।';

  @override
  String get errWeakPassword => 'पासवर्ड में कम से कम 6 अक्षर रखें।';

  @override
  String get errInvalidEmail => 'ईमेल पता जाँच लें।';

  @override
  String get errCodeNotFound =>
      'यह कोड मौजूद नहीं है। जिसने बनाया है, उनसे जाँच लें।';

  @override
  String get errCodeExpired =>
      'इस कोड की समय-सीमा खत्म हो गई है। माता-पिता से नया कोड माँगें।';

  @override
  String get errCodeWrongKind =>
      'यह कोड किसी दूसरी तरह से जुड़ने के लिए है। सही कोड माँगें।';

  @override
  String get errNeedsRecentLogin =>
      'सुरक्षा के लिए साइन आउट करें, फिर से साइन इन करें और दोबारा कोशिश करें।';

  @override
  String get errNetwork =>
      'इंटरनेट कनेक्शन नहीं है। ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get errUnknown => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get setUpFamily => 'अपना परिवार सेट करें';

  @override
  String get createFamily => 'परिवार बनाएँ';

  @override
  String get familyName => 'परिवार का नाम';

  @override
  String get yourName => 'परिवार में आपका नाम';

  @override
  String get joinFamily => 'अपने जीवनसाथी के परिवार से जुड़ें';

  @override
  String get inviteCode => 'आमंत्रण कोड';

  @override
  String get continueAction => 'आगे बढ़ें';

  @override
  String get enterCode => 'माता-पिता के फ़ोन पर दिखा कोड डालें।';

  @override
  String get pairCode => 'कोड';

  @override
  String get join => 'जुड़ें';

  @override
  String get family => 'परिवार';

  @override
  String get addChild => 'बच्चा जोड़ें';

  @override
  String get inviteParent => 'दूसरे माता-पिता को आमंत्रित करें';

  @override
  String get nickname => 'नाम या उपनाम';

  @override
  String get ageBand => 'उम्र';

  @override
  String get ageUnder6 => '6 से कम';

  @override
  String get age6to9 => '6 से 9';

  @override
  String get age10to12 => '10 से 12';

  @override
  String get ageTeen => '13 से 17';

  @override
  String get ownDevice => 'उसका अपना फ़ोन या टैबलेट है';

  @override
  String get consentTitle => 'माता-पिता की सहमति';

  @override
  String get consentBody =>
      'मैं इस बच्चे का माता-पिता या अभिभावक हूँ। मैं सहमत हूँ कि Family Habits बच्चे का उपनाम, उम्र वर्ग और आदतों के चेक-इन सहेजे, ताकि हमारा परिवार मिलकर आदतें ट्रैक कर सके। मैं यह जानकारी कभी भी मिटा सकता/सकती हूँ।';

  @override
  String get consentCheck => 'मैं सहमत हूँ';

  @override
  String get save => 'सहेजें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get pairDevice => 'डिवाइस जोड़ें';

  @override
  String get sharedDevice => 'परिवार का साझा डिवाइस जोड़ें';

  @override
  String get codeInstructions =>
      'दूसरे डिवाइस पर Family Habits खोलें, “कोड से जुड़ें” पर टैप करें और यह कोड डालें। यह 24 घंटे तक, एक बार काम करता है।';

  @override
  String get setPin => 'पिन सेट करें';

  @override
  String get removePin => 'पिन हटाएँ';

  @override
  String get pinTitle => 'पिन डालें';

  @override
  String get pinWrong => 'गलत पिन';

  @override
  String removeMemberConfirm(String name) {
    return '$name और उनकी सभी आदतें मिटाएँ?';
  }

  @override
  String get weekStartsOn => 'सप्ताह शुरू होता है';

  @override
  String get weekStartAuto => 'भाषा के अनुसार';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get deleteAccount => 'खाता मिटाएँ';

  @override
  String get deleteOwnerBody =>
      'इससे आपका खाता और पूरा परिवार मिट जाएगा: हर प्रोफ़ाइल, आदत और चेक-इन। इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteParentBody =>
      'इससे आपका खाता और इस परिवार में आपकी प्रोफ़ाइल मिट जाएगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String get unpairDevice => 'यह डिवाइस डिस्कनेक्ट करें';

  @override
  String get unpairBody =>
      'यह डिवाइस परिवार से हट जाएगा। माता-पिता नए कोड से इसे फिर जोड़ सकते हैं।';

  @override
  String get demoBanner => 'नमूना परिवार। बदलाव सहेजे नहीं जाते।';

  @override
  String get addHabit => 'आदत जोड़ें';

  @override
  String get editHabit => 'आदत बदलें';

  @override
  String get habitName => 'आदत का नाम';

  @override
  String get category => 'श्रेणी';

  @override
  String get habitFor => 'किसके लिए';

  @override
  String get wholeFamily => 'पूरा परिवार';

  @override
  String deleteHabitConfirm(String habit) {
    return '“$habit” और उसका इतिहास मिटाएँ?';
  }

  @override
  String get noHabitsYet => 'अभी कोई आदत नहीं है।';

  @override
  String get members => 'सदस्य';

  @override
  String get settings => 'सेटिंग';

  @override
  String get everyDay => 'हर दिन';

  @override
  String get catBreakHabit => 'आदत छोड़ें';

  @override
  String get catMindfulness => 'माइंडफ़ुलनेस';

  @override
  String get catFamilyCare => 'परिवार की देखभाल और पेरेंटिंग';

  @override
  String get catFamilyMeals => 'पारिवारिक भोजन और मिलन';

  @override
  String get catHobbies => 'शौक और मौज-मस्ती';

  @override
  String get groupSelf => 'अपना ख़याल रखना';

  @override
  String get groupFamily => 'अपने परिवार का ख़याल रखना';

  @override
  String get groupDaily => 'मेरी ज़िम्मेदारियाँ';

  @override
  String get groupLeisure => 'ज़िंदगी का आनंद लेना';

  @override
  String get createMyOwnHabit => 'अपनी आदत बनाएँ';

  @override
  String get createMyOwnCategory => 'अपनी श्रेणी बनाएँ';

  @override
  String createNamedHabit(String name) {
    return '“$name” को अपनी आदत के रूप में बनाएँ';
  }

  @override
  String get searchHabitsHint => 'खोजें, जैसे “पार्क” या “किताब”';

  @override
  String get noMatchingHabits =>
      'कोई तैयार आदत मेल नहीं खाती। आप अपनी आदत बना सकते हैं।';

  @override
  String get ourCategories => 'हमारे परिवार की श्रेणियाँ';

  @override
  String get categoryName => 'श्रेणी का नाम';

  @override
  String get categoryHabits => 'इस श्रेणी की आदतें';

  @override
  String get addHabitToCategory => 'आदत जोड़ें';

  @override
  String get editCategory => 'श्रेणी बदलें';

  @override
  String get deleteCategory => 'श्रेणी हटाएँ';

  @override
  String deleteCategoryConfirm(String name) {
    return '“$name” हटाएँ? इसमें पहले से मौजूद आदतें बनी रहेंगी।';
  }

  @override
  String get otherCategory => 'अन्य';

  @override
  String get loadFailed =>
      'आपका परिवार लोड नहीं हो सका। अपना इंटरनेट कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get tryAgain => 'फिर से कोशिश करें';

  @override
  String hiName(String name) {
    return 'नमस्ते, $name!';
  }

  @override
  String get howOften => 'कितनी बार';

  @override
  String get specificDays => 'चुने हुए दिन';

  @override
  String get pickADay => 'कम से कम एक दिन चुनें';

  @override
  String get otherDays => 'दूसरे दिन';

  @override
  String get reminders => 'रिमाइंडर';

  @override
  String get remindersIntro =>
      'अपनी आदतें पूरी करने के लिए रोज़ रिमाइंडर पाएँ। रिमाइंडर इसी फ़ोन पर सेट होते हैं।';

  @override
  String get reminderOff => 'कोई रिमाइंडर नहीं';

  @override
  String get reminderMorning => 'हर सुबह';

  @override
  String get reminderEvening => 'हर शाम';

  @override
  String get reminderTwice => 'दिन में दो बार';

  @override
  String get morningTime => 'सुबह का रिमाइंडर';

  @override
  String get eveningTime => 'शाम का रिमाइंडर';

  @override
  String reminderSummaryMorning(String time) {
    return 'हर सुबह $time बजे';
  }

  @override
  String reminderSummaryEvening(String time) {
    return 'हर शाम $time बजे';
  }

  @override
  String reminderSummaryTwice(String morning, String evening) {
    return 'हर दिन $morning और $evening बजे';
  }

  @override
  String get remindersBlocked =>
      'Family Habits की सूचनाएँ बंद हैं। रिमाइंडर पाने के लिए फ़ोन की सेटिंग में इन्हें चालू करें।';

  @override
  String get reminderMorningBody =>
      'सुप्रभात! आज की आदतें आपका इंतज़ार कर रही हैं।';

  @override
  String get reminderEveningBody => 'आज का दिन कैसा रहा? अपनी आदतें पूरी करें।';

  @override
  String get habitPicture => 'चित्र';

  @override
  String get pickAnEmoji => 'इस आदत के लिए इमोजी चुनें';

  @override
  String get useCategoryIcon => 'श्रेणी का आइकन इस्तेमाल करें';

  @override
  String get typeAnyEmoji => 'या कोई भी इमोजी लिखें';

  @override
  String get useThis => 'चुनें';

  @override
  String get myDay => 'मेरा दिन';

  @override
  String get myProgress => 'मेरी प्रगति';

  @override
  String get habitIdeas => 'आदतों के सुझाव';

  @override
  String get familyProgress => 'परिवार की प्रगति';

  @override
  String get familySettings => 'परिवार की सेटिंग';

  @override
  String get weekTab => 'सप्ताह';

  @override
  String get monthTab => 'महीना';

  @override
  String get myWeek => 'मेरा सप्ताह';

  @override
  String get myMonth => 'मेरा महीना';

  @override
  String get familyMonth => 'परिवार का महीना';

  @override
  String get byHabit => 'आदत के अनुसार';

  @override
  String get byPerson => 'व्यक्ति के अनुसार';

  @override
  String get previous => 'पिछला';

  @override
  String get next => 'अगला';

  @override
  String get account => 'खाता';

  @override
  String get thisWeek => 'इस सप्ताह';

  @override
  String get thisMonth => 'इस महीने';

  @override
  String get menuPlace => 'मेन्यू';

  @override
  String get menuTop => 'ऊपर';

  @override
  String get menuBottom => 'नीचे';
}
