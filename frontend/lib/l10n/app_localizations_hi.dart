// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get splashTagline => 'आपका सरल डिजिटल सहायक';

  @override
  String get splashEasyLiving => 'आसान जीवन के लिए बनाया गया';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get welcomeTitle => 'नमस्ते!';

  @override
  String get welcomeSubtitle => 'शुरू करने के लिए अपना फोन नंबर दर्ज करें।';

  @override
  String get phoneNumber => 'फोन नंबर';

  @override
  String get continueLabel => 'आगे बढ़ें';

  @override
  String get termsNotice =>
      'आगे बढ़ने पर, आप हमारी सेवा की शर्तों और गोपनीयता नीति से सहमत होते हैं।';

  @override
  String get phoneNumberHint => '98765 43210';

  @override
  String get phoneNumberHelp => 'अपना 10 अंकों का मोबाइल नंबर दर्ज करें';

  @override
  String get countryCodePlus91 => 'देश कोड प्लस 91';

  @override
  String get backToPhoneNumber => 'फोन नंबर पर वापस जाएँ';

  @override
  String get verifyYourPhone => 'फोन सत्यापित करें';

  @override
  String get verifyYourPhoneNumber => 'अपना फोन नंबर सत्यापित करें';

  @override
  String otpSentTo(Object phone) {
    return '$phone पर भेजा गया 6 अंकों का कोड दर्ज करें।';
  }

  @override
  String get verificationCode => 'सत्यापन कोड';

  @override
  String get otpHint => '••••••';

  @override
  String get enterAllDigits => 'सभी 6 अंक दर्ज करें';

  @override
  String get verify => 'सत्यापित करें';

  @override
  String get resendOtp => 'OTP फिर भेजें';

  @override
  String resendOtpIn(Object seconds) {
    return 'OTP फिर भेजें: 00:$seconds';
  }

  @override
  String get changePhoneNumber => 'फोन नंबर बदलें';

  @override
  String get codeAccepted =>
      'कोड स्वीकार हो गया। अगली स्क्रीन अभी तैयार नहीं है।';

  @override
  String get newCodeSent => 'नया कोड भेज दिया गया है।';

  @override
  String get yourPhone => 'आपका फोन';

  @override
  String get home => 'होम';

  @override
  String get sos => 'SOS';

  @override
  String get profile => 'प्रोफाइल';

  @override
  String todayTime(Object time) {
    return 'आज, $time';
  }

  @override
  String homeDateTime(Object dateTime) {
    return '$dateTime';
  }

  @override
  String get goodMorning => 'सुप्रभात!';

  @override
  String get goodAfternoon => 'शुभ दोपहर!';

  @override
  String get goodEvening => 'शुभ संध्या!';

  @override
  String get goodNight => 'शुभ रात्रि!';

  @override
  String get homeGreetingSupport =>
      'सहारा मदद के लिए तैयार है। किसी भी सेवा पर टैप करें या अपनी भाषा में बोलें।';

  @override
  String get dailyServices => 'रोज़ाना सेवाएँ';

  @override
  String get simpleAndSafe => 'सरल और सुरक्षित';

  @override
  String get bankingAndPension => 'बैंकिंग और पेंशन';

  @override
  String get payBills => 'बिल भरें';

  @override
  String get medicineReminder => 'दवा रिमाइंडर';

  @override
  String get governmentServices => 'सरकारी सेवाएँ';

  @override
  String get chat => 'चैट';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get name => 'नाम';

  @override
  String get save => 'सहेजें';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get emergencyContacts => 'आपातकालीन संपर्क';

  @override
  String get textSize => 'टेक्स्ट का आकार';

  @override
  String get voiceReadingSpeed => 'आवाज़ पढ़ने की गति';

  @override
  String get language => 'भाषा';

  @override
  String get safeMode => 'सुरक्षित मोड';

  @override
  String get logOut => 'लॉग आउट';

  @override
  String get profilePlaceholderName => 'अपना नाम जोड़ें';

  @override
  String get profilePlaceholderPhone => 'फोन नंबर उपलब्ध नहीं है';

  @override
  String get medium => 'मध्यम';

  @override
  String get normal => 'सामान्य';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get marathi => 'मराठी';

  @override
  String get emergencyContactsSupport => 'एक टैप में तुरंत फोन कॉल';

  @override
  String get quickSettings => 'त्वरित सेटिंग्स';

  @override
  String get quickSettingsSupport => 'देखने और सुनने में आसान';

  @override
  String get large => 'बड़ा';

  @override
  String get extra => 'अतिरिक्त';

  @override
  String get slowAndClear => 'धीमी और स्पष्ट';

  @override
  String get languageSupport =>
      'अंग्रेज़ी (हिंदी या मराठी में बदलने के लिए टैप करें)';

  @override
  String get safeModeOn => 'सुरक्षित मोड चालू है';

  @override
  String get safeModeDescription =>
      'सहारा कभी भी बैंक पिन या ओटीपी नहीं मांगेगा। आप सुरक्षित हैं।';

  @override
  String get contactAnanya => 'अनन्या (बेटी)';

  @override
  String get contactRahul => 'राहुल (बेटा)';

  @override
  String get contactAnanyaPhone => '+91 98111 22334';

  @override
  String get contactRahulPhone => '+91 98222 33445';

  @override
  String get call => 'कॉल करें';

  @override
  String get logOutOfSahara => 'सहारा से लॉग आउट करें';

  @override
  String get saharaCompanion => 'सहारा साथी';

  @override
  String get chatSampleUserMessage =>
      'क्या आप शुरुआत करने में मेरी मदद कर सकते हैं?';

  @override
  String get chatYou => 'आप';

  @override
  String get chatAssistantTitle => 'मैं मदद के लिए यहाँ हूँ';

  @override
  String get chatAssistantMessage =>
      'ज़रूर। आप कोई सवाल पूछ सकते हैं और मैं आपको सरल, स्पष्ट जानकारी के साथ मार्गदर्शन दूँगा।';

  @override
  String get chatDummyResponse =>
      'मुझे आपका संदेश मिल गया है। AI जवाब जल्द ही जोड़े जाएंगे।';

  @override
  String get chatSafetyNote =>
      'सुरक्षा सूचना: चैट में अपना पिन, पासवर्ड या ओटीपी कभी साझा न करें।';

  @override
  String get chatSuggestedAction => 'एक उदाहरण दिखाएँ';

  @override
  String get listenAloud => 'सुनें';

  @override
  String get chatStepsTitle => 'शुरू करने का आसान तरीका:';

  @override
  String get chatStepOne => 'बताएँ कि आपको किस बात में मदद चाहिए।';

  @override
  String get chatStepTwo => 'कोई विकल्प चुनें या अपना सवाल पूछें।';

  @override
  String get chatSuggestionOne => 'सेवाएँ देखें';

  @override
  String get chatSuggestionTwo => 'जानें सहारा कैसे मदद करता है';

  @override
  String get chatSuggestionThree => 'सुरक्षा सुझाव';

  @override
  String get suggestedActions => 'सुझाए गए विकल्प:';

  @override
  String get tapToSpeak => 'बोलने के लिए टैप करें';

  @override
  String get speakSlowly => 'अपनी भाषा में धीरे बोलें';

  @override
  String get typeYourQuestion => 'अपना सवाल यहाँ लिखें...';

  @override
  String get send => 'भेजें';
}
