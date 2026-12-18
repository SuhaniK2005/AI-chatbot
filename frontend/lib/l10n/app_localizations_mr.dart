// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get splashTagline => 'तुमचा सोपा डिजिटल सहाय्यक';

  @override
  String get splashEasyLiving => 'सोप्या जीवनासाठी बनवलेले';

  @override
  String get selectLanguage => 'भाषा निवडा';

  @override
  String get welcomeTitle => 'नमस्कार!';

  @override
  String get welcomeSubtitle => 'सुरू करण्यासाठी तुमचा फोन नंबर भरा.';

  @override
  String get phoneNumber => 'फोन नंबर';

  @override
  String get continueLabel => 'पुढे जा';

  @override
  String get termsNotice =>
      'पुढे गेल्यावर, तुम्ही आमच्या सेवा अटी आणि गोपनीयता धोरणाशी सहमत होता.';

  @override
  String get phoneNumberHint => '98765 43210';

  @override
  String get phoneNumberHelp => 'तुमचा 10 अंकी मोबाईल नंबर भरा';

  @override
  String get countryCodePlus91 => 'देश कोड प्लस 91';

  @override
  String get backToPhoneNumber => 'फोन नंबरकडे परत जा';

  @override
  String get verifyYourPhone => 'फोन पडताळा';

  @override
  String get verifyYourPhoneNumber => 'तुमचा फोन नंबर पडताळा';

  @override
  String otpSentTo(Object phone) {
    return '$phone वर पाठवलेला 6 अंकी कोड भरा.';
  }

  @override
  String get verificationCode => 'पडताळणी कोड';

  @override
  String get otpHint => '••••••';

  @override
  String get enterAllDigits => 'सर्व 6 अंक भरा';

  @override
  String get verify => 'पडताळा';

  @override
  String get resendOtp => 'OTP पुन्हा पाठवा';

  @override
  String resendOtpIn(Object seconds) {
    return 'OTP पुन्हा पाठवा: 00:$seconds';
  }

  @override
  String get changePhoneNumber => 'फोन नंबर बदला';

  @override
  String get codeAccepted => 'कोड स्वीकारला. पुढची स्क्रीन अजून तयार नाही.';

  @override
  String get newCodeSent => 'नवीन कोड पाठवला आहे.';

  @override
  String get yourPhone => 'तुमचा फोन';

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
  String get goodMorning => 'शुभ प्रभात!';

  @override
  String get goodAfternoon => 'शुभ दुपार!';

  @override
  String get goodEvening => 'शुभ संध्या!';

  @override
  String get goodNight => 'शुभ रात्री!';

  @override
  String get homeGreetingSupport =>
      'सहारा मदतीसाठी तयार आहे. कोणतीही सेवा टॅप करा किंवा तुमच्या भाषेत बोला.';

  @override
  String get dailyServices => 'दैनिक सेवा';

  @override
  String get simpleAndSafe => 'सोपे आणि सुरक्षित';

  @override
  String get bankingAndPension => 'बँकिंग आणि पेन्शन';

  @override
  String get payBills => 'बिले भरा';

  @override
  String get medicineReminder => 'औषध स्मरण';

  @override
  String get governmentServices => 'शासकीय सेवा';

  @override
  String get chat => 'चॅट';

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get name => 'नाव';

  @override
  String get save => 'जतन करा';

  @override
  String get editProfile => 'प्रोफाइल संपादित करा';

  @override
  String get emergencyContacts => 'आपत्कालीन संपर्क';

  @override
  String get textSize => 'मजकूर आकार';

  @override
  String get voiceReadingSpeed => 'आवाज वाचण्याची गती';

  @override
  String get language => 'भाषा';

  @override
  String get safeMode => 'सुरक्षित मोड';

  @override
  String get logOut => 'लॉग आउट';

  @override
  String get profilePlaceholderName => 'तुमचे नाव जोडा';

  @override
  String get profilePlaceholderPhone => 'फोन नंबर उपलब्ध नाही';

  @override
  String get medium => 'मध्यम';

  @override
  String get normal => 'सामान्य';

  @override
  String get english => 'इंग्रजी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get marathi => 'मराठी';

  @override
  String get emergencyContactsSupport => 'एका टॅपवर त्वरित फोन कॉल';

  @override
  String get quickSettings => 'जलद सेटिंग्ज';

  @override
  String get quickSettingsSupport => 'पाहण्यास आणि ऐकण्यास सोपे';

  @override
  String get large => 'मोठा';

  @override
  String get extra => 'अतिरिक्त';

  @override
  String get slowAndClear => 'हळू आणि स्पष्ट';

  @override
  String get languageSupport =>
      'इंग्रजी (हिंदी किंवा मराठीवर बदलण्यासाठी टॅप करा)';

  @override
  String get safeModeOn => 'सुरक्षित मोड चालू आहे';

  @override
  String get safeModeDescription =>
      'सहारा कधीही बँक पिन किंवा ओटीपी विचारणार नाही. तुम्ही सुरक्षित आहात.';

  @override
  String get contactAnanya => 'अनन्या (मुलगी)';

  @override
  String get contactRahul => 'राहुल (मुलगा)';

  @override
  String get contactAnanyaPhone => '+91 98111 22334';

  @override
  String get contactRahulPhone => '+91 98222 33445';

  @override
  String get call => 'कॉल करा';

  @override
  String get logOutOfSahara => 'सहारामधून लॉग आउट करा';

  @override
  String get saharaCompanion => 'सहारा सोबती';

  @override
  String get chatSampleUserMessage =>
      'सुरुवात करण्यासाठी तुम्ही मला मदत करू शकता का?';

  @override
  String get chatYou => 'तुम्ही';

  @override
  String get chatAssistantTitle => 'मी मदतीसाठी येथे आहे';

  @override
  String get chatAssistantMessage =>
      'नक्कीच. तुम्ही प्रश्न विचारू शकता आणि मी तुम्हाला सोप्या, स्पष्ट माहितीसह मार्गदर्शन करेन.';

  @override
  String get chatDummyResponse =>
      'मला तुमचा संदेश मिळाला आहे. AI उत्तरे लवकरच जोडली जातील.';

  @override
  String get chatSafetyNote =>
      'सुरक्षा सूचना: चॅटमध्ये तुमचा पिन, पासवर्ड किंवा ओटीपी कधीही शेअर करू नका.';

  @override
  String get chatSuggestedAction => 'उदाहरण दाखवा';

  @override
  String get listenAloud => 'ऐका';

  @override
  String get chatStepsTitle => 'सुरुवात करण्याचा सोपा मार्ग:';

  @override
  String get chatStepOne => 'तुम्हाला कशासाठी मदत हवी आहे ते सांगा.';

  @override
  String get chatStepTwo => 'पर्याय निवडा किंवा तुमचा प्रश्न विचारा.';

  @override
  String get chatSuggestionOne => 'सेवा पाहा';

  @override
  String get chatSuggestionTwo => 'सहारा कशी मदत करते ते जाणून घ्या';

  @override
  String get chatSuggestionThree => 'सुरक्षा सूचना';

  @override
  String get suggestedActions => 'सुचवलेल्या कृती:';

  @override
  String get tapToSpeak => 'बोलण्यासाठी टॅप करा';

  @override
  String get speakSlowly => 'तुमच्या भाषेत हळू बोला';

  @override
  String get typeYourQuestion => 'तुमचा प्रश्न येथे लिहा...';

  @override
  String get send => 'पाठवा';
}
