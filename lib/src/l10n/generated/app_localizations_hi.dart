// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'एस्टर';

  @override
  String get splashTagline => 'समझदारी से योजना बनाएं। तेज़ी से आगे बढ़ें।';

  @override
  String get splashDescription =>
      'ऑनबोर्डिंग, ऑथेंटिकेशन और एक बेहतर होम शेल के लिए एक परिष्कृत शुरुआती अनुभव।';

  @override
  String get onboardingTitle => 'अपने दिन को उद्देश्य के साथ डिज़ाइन करें।';

  @override
  String get onboardingDescription =>
      'एस्टर शांत इंटरफ़ेस और मज़बूत सूचना संरचना को मिलाता है ताकि पहली बार का अनुभव भी तैयार उत्पाद जैसा लगे, न कि प्लेसहोल्डर जैसा।';

  @override
  String get onboardingItem1Title => 'दैनिक प्रवाह';

  @override
  String get onboardingItem1Description =>
      'वर्क ब्लॉक्स, व्यक्तिगत रूटीन और फोकस विंडो की योजना बनाएं।';

  @override
  String get onboardingItem2Title => 'साझा तालमेल';

  @override
  String get onboardingItem2Description =>
      'सरल स्टेटस स्नैपशॉट्स के साथ टीम को एक दिशा में रखें।';

  @override
  String get onboardingItem3Title => 'बेहतर निष्पादन';

  @override
  String get onboardingItem3Description =>
      'कम रुकावट के साथ लक्ष्यों को कार्रवाई में बदलें।';

  @override
  String get continueToLogin => 'लॉगिन पर जाएँ';

  @override
  String get onboardingFooter =>
      'स्वच्छ ऑनबोर्डिंग, स्केलेबल आर्किटेक्चर और तेज़ी से इटरेशन के लिए तैयार।';

  @override
  String get onboardingCompleted => 'ऑनबोर्डिंग पूरी हो गई';

  @override
  String get loginWelcomeBack => 'वापसी पर स्वागत है';

  @override
  String get loginDescription =>
      'अपना फ्लो जारी रखने, प्राथमिकताएँ देखने और वहीं से शुरू करने के लिए लॉगिन करें जहाँ आपने छोड़ा था।';

  @override
  String get workEmail => 'कार्य ईमेल';

  @override
  String get workEmailHint => 'name@company.com';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordHint => 'पासवर्ड दर्ज करें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordNotReady => 'फॉरगॉट पासवर्ड फ़्लो अभी जुड़ा नहीं है';

  @override
  String get login => 'लॉग इन';

  @override
  String get welcomeBackToast => 'वापसी पर स्वागत है';

  @override
  String get invalidCredentials => 'अमान्य क्रेडेंशियल्स दिए गए हैं';

  @override
  String get quickAccess => 'त्वरित पहुँच';

  @override
  String get biometricReady => 'बायोमेट्रिक तैयार';

  @override
  String get ssoCompatible => 'SSO संगत';

  @override
  String get secureSession => 'सुरक्षित सत्र';

  @override
  String get homeTab => 'होम';

  @override
  String get profileTab => 'प्रोफ़ाइल';

  @override
  String get settingsTab => 'सेटिंग्स';

  @override
  String switchedTo(String tab) {
    return '$tab पर स्विच किया गया';
  }

  @override
  String get homeGreeting => 'सुप्रभात, कृष्णा';

  @override
  String get homeDescription =>
      'आपका दिन फोकस वर्क, मीटिंग्स और रिकवरी के बीच संतुलित है।';

  @override
  String get todayScore => 'आज का स्कोर';

  @override
  String get todayScoreDescription =>
      'आप अपनी साप्ताहिक योजना लक्ष्य से आगे चल रहे हैं।';

  @override
  String get focusBlocks => 'फोकस ब्लॉक्स';

  @override
  String get meetings => 'मीटिंग्स';

  @override
  String get nextUp => 'अगला काम';

  @override
  String get designCritique => 'डिज़ाइन समीक्षा';

  @override
  String get designCritiqueSubtitle =>
      'मोबाइल ऑनबोर्डिंग और कंपोनेंट पॉलिश की समीक्षा करें।';

  @override
  String get deepWorkSprint => 'डीप वर्क स्प्रिंट';

  @override
  String get deepWorkSprintSubtitle =>
      'यूआई स्कैफ़ोल्डिंग को अंतिम रूप दें और टोकन डॉक्यूमेंट करें।';

  @override
  String get profileName => 'कृष्णा कुमार वर्मा';

  @override
  String get profileRole => 'सीनियर प्रोडक्ट बिल्डर';

  @override
  String get skillUiSystems => 'यूआई सिस्टम्स';

  @override
  String get skillFlutter => 'फ़्लटर';

  @override
  String get skillStrategy => 'रणनीति';

  @override
  String get email => 'ईमेल';

  @override
  String get team => 'टीम';

  @override
  String get location => 'स्थान';

  @override
  String get teamValue => 'प्रोडक्ट एक्सपीरियंस';

  @override
  String get locationValue => 'बेंगलुरु, भारत';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsDescription =>
      'एनवायरनमेंट स्ट्रैटेजी पहले से जुड़ी हुई है ताकि QA, DEV और PROD सुरक्षित रूप से अलग-अलग काम कर सकें जब सेवाएँ जोड़ी जाएँ।';

  @override
  String get currentEnvironment => 'वर्तमान एनवायरनमेंट';

  @override
  String get networkStatus => 'नेटवर्क स्थिति';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get offline => 'ऑफ़लाइन';

  @override
  String get localStorage => 'लोकल स्टोरेज';

  @override
  String onboardingStatus(String value) {
    return 'ऑनबोर्डिंग: $value';
  }

  @override
  String loggedInStatus(String value) {
    return 'लॉग इन: $value';
  }

  @override
  String get notifications => 'नोटिफिकेशन्स';

  @override
  String get notificationsSubtitle =>
      'अलर्ट्स, रिमाइंडर्स और डिलीवरी प्राथमिकताएँ प्लान करें।';

  @override
  String get appearance => 'दिखावट';

  @override
  String get appearanceSubtitle =>
      'रंग टोकन और टाइपोग्राफी अब एक ही थीम लेयर से आती हैं।';

  @override
  String get privacy => 'गोपनीयता';

  @override
  String get privacySubtitle =>
      'ऑथेंटिकेशन और सेशन नियम बाद में यहाँ जोड़े जा सकते हैं।';

  @override
  String get language => 'भाषा';

  @override
  String get languageSubtitle => 'ऐप का पाठ किस भाषा में दिखे, यह चुनें।';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';
}
