// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splashTagline => 'Your simple digital assistant';

  @override
  String get splashEasyLiving => 'DESIGNED FOR EASY LIVING';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get welcomeTitle => 'Welcome!';

  @override
  String get welcomeSubtitle => 'Enter your phone number to get started.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get continueLabel => 'Continue';

  @override
  String get termsNotice =>
      'By continuing, you agree to our Terms of Service and Privacy Policy.';

  @override
  String get phoneNumberHint => '98765 43210';

  @override
  String get phoneNumberHelp => 'Enter your 10-digit mobile number';

  @override
  String get countryCodePlus91 => 'Country code plus 91';

  @override
  String get backToPhoneNumber => 'Back to phone number';

  @override
  String get verifyYourPhone => 'Verify your phone';

  @override
  String get verifyYourPhoneNumber => 'Verify your phone number';

  @override
  String otpSentTo(Object phone) {
    return 'Enter the 6-digit code sent to $phone.';
  }

  @override
  String get verificationCode => 'Verification code';

  @override
  String get otpHint => '••••••';

  @override
  String get enterAllDigits => 'Enter all 6 digits';

  @override
  String get verify => 'Verify';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String resendOtpIn(Object seconds) {
    return 'Resend OTP in 00:$seconds';
  }

  @override
  String get changePhoneNumber => 'Change phone number';

  @override
  String get codeAccepted =>
      'Code accepted. The next screen is not implemented yet.';

  @override
  String get newCodeSent => 'A new code has been sent.';

  @override
  String get yourPhone => 'your phone';

  @override
  String get home => 'Home';

  @override
  String get sos => 'SOS';

  @override
  String get profile => 'Profile';

  @override
  String todayTime(Object time) {
    return 'Today, $time';
  }

  @override
  String homeDateTime(Object dateTime) {
    return '$dateTime';
  }

  @override
  String get goodMorning => 'Good Morning!';

  @override
  String get goodAfternoon => 'Good Afternoon!';

  @override
  String get goodEvening => 'Good Evening!';

  @override
  String get goodNight => 'Good Night!';

  @override
  String get homeGreetingSupport =>
      'Sahara is ready to help. Tap any service or speak in your own language.';

  @override
  String get dailyServices => 'Daily Services';

  @override
  String get simpleAndSafe => 'Simple & Safe';

  @override
  String get bankingAndPension => 'Banking & Pension';

  @override
  String get payBills => 'Pay Bills';

  @override
  String get medicineReminder => 'Medicine Reminder';

  @override
  String get governmentServices => 'Government Services';

  @override
  String get chat => 'Chat';

  @override
  String get settings => 'Settings';

  @override
  String get name => 'Name';

  @override
  String get save => 'Save';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get emergencyContacts => 'Emergency Contacts';

  @override
  String get textSize => 'Text Size';

  @override
  String get voiceReadingSpeed => 'Voice Reading Speed';

  @override
  String get language => 'Language';

  @override
  String get safeMode => 'Safe Mode';

  @override
  String get logOut => 'Log Out';

  @override
  String get profilePlaceholderName => 'Add your name';

  @override
  String get profilePlaceholderPhone => 'Phone number not available';

  @override
  String get medium => 'Medium';

  @override
  String get normal => 'Normal';

  @override
  String get english => 'English';

  @override
  String get hindi => 'Hindi';

  @override
  String get marathi => 'Marathi';

  @override
  String get emergencyContactsSupport => 'One-tap instant phone call';

  @override
  String get quickSettings => 'Quick Settings';

  @override
  String get quickSettingsSupport => 'Easy to see and hear';

  @override
  String get large => 'Large';

  @override
  String get extra => 'Extra';

  @override
  String get slowAndClear => 'Slow & Clear';

  @override
  String get languageSupport => 'English (Tap to switch to Hindi or Marathi)';

  @override
  String get safeModeOn => 'Safe Mode is ON';

  @override
  String get safeModeDescription =>
      'Sahara will never ask for bank PINs or OTPs. You are protected.';

  @override
  String get contactAnanya => 'Ananya (Daughter)';

  @override
  String get contactRahul => 'Rahul (Son)';

  @override
  String get contactAnanyaPhone => '+91 98111 22334';

  @override
  String get contactRahulPhone => '+91 98222 33445';

  @override
  String get call => 'Call';

  @override
  String get logOutOfSahara => 'Log Out of Sahara';

  @override
  String get saharaCompanion => 'Sahara Companion';

  @override
  String get chatSampleUserMessage => 'Can you help me get started?';

  @override
  String get chatYou => 'You';

  @override
  String get chatAssistantTitle => 'I am here to help';

  @override
  String get chatAssistantMessage =>
      'Of course. Ask me a question and I will guide you with simple, clear information.';

  @override
  String get chatDummyResponse =>
      'I received your message. AI responses will be connected soon.';

  @override
  String get chatSafetyNote =>
      'Safety note: Never share your PIN, password, or OTP in a chat.';

  @override
  String get chatSuggestedAction => 'Show me an example';

  @override
  String get listenAloud => 'Listen Aloud';

  @override
  String get chatStepsTitle => 'A simple way to begin:';

  @override
  String get chatStepOne => 'Tell me what you would like help with.';

  @override
  String get chatStepTwo => 'Choose an option or ask your question.';

  @override
  String get chatSuggestionOne => 'Explore services';

  @override
  String get chatSuggestionTwo => 'Learn how Sahara helps';

  @override
  String get chatSuggestionThree => 'Safety tips';

  @override
  String get suggestedActions => 'Suggested actions:';

  @override
  String get tapToSpeak => 'Tap to Speak';

  @override
  String get speakSlowly => 'Speak slowly in your language';

  @override
  String get typeYourQuestion => 'Type your question here...';

  @override
  String get send => 'Send';
}
