import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('hi'),
    Locale('mr')
  ];

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your simple digital assistant'**
  String get splashTagline;

  /// No description provided for @splashEasyLiving.
  ///
  /// In en, this message translates to:
  /// **'DESIGNED FOR EASY LIVING'**
  String get splashEasyLiving;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to get started.'**
  String get welcomeSubtitle;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @termsNotice.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our Terms of Service and Privacy Policy.'**
  String get termsNotice;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'98765 43210'**
  String get phoneNumberHint;

  /// No description provided for @phoneNumberHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter your 10-digit mobile number'**
  String get phoneNumberHelp;

  /// No description provided for @countryCodePlus91.
  ///
  /// In en, this message translates to:
  /// **'Country code plus 91'**
  String get countryCodePlus91;

  /// No description provided for @backToPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Back to phone number'**
  String get backToPhoneNumber;

  /// No description provided for @verifyYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Verify your phone'**
  String get verifyYourPhone;

  /// No description provided for @verifyYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify your phone number'**
  String get verifyYourPhoneNumber;

  /// No description provided for @otpSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to {phone}.'**
  String otpSentTo(Object phone);

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @otpHint.
  ///
  /// In en, this message translates to:
  /// **'••••••'**
  String get otpHint;

  /// No description provided for @enterAllDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter all 6 digits'**
  String get enterAllDigits;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @resendOtpIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in 00:{seconds}'**
  String resendOtpIn(Object seconds);

  /// No description provided for @changePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Change phone number'**
  String get changePhoneNumber;

  /// No description provided for @codeAccepted.
  ///
  /// In en, this message translates to:
  /// **'Code accepted. The next screen is not implemented yet.'**
  String get codeAccepted;

  /// No description provided for @newCodeSent.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent.'**
  String get newCodeSent;

  /// No description provided for @yourPhone.
  ///
  /// In en, this message translates to:
  /// **'your phone'**
  String get yourPhone;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @sos.
  ///
  /// In en, this message translates to:
  /// **'SOS'**
  String get sos;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @todayTime.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String todayTime(Object time);

  /// No description provided for @homeDateTime.
  ///
  /// In en, this message translates to:
  /// **'{dateTime}'**
  String homeDateTime(Object dateTime);

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning!'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon!'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening!'**
  String get goodEvening;

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good Night!'**
  String get goodNight;

  /// No description provided for @homeGreetingSupport.
  ///
  /// In en, this message translates to:
  /// **'Sahara is ready to help. Tap any service or speak in your own language.'**
  String get homeGreetingSupport;

  /// No description provided for @dailyServices.
  ///
  /// In en, this message translates to:
  /// **'Daily Services'**
  String get dailyServices;

  /// No description provided for @simpleAndSafe.
  ///
  /// In en, this message translates to:
  /// **'Simple & Safe'**
  String get simpleAndSafe;

  /// No description provided for @bankingAndPension.
  ///
  /// In en, this message translates to:
  /// **'Banking & Pension'**
  String get bankingAndPension;

  /// No description provided for @payBills.
  ///
  /// In en, this message translates to:
  /// **'Pay Bills'**
  String get payBills;

  /// No description provided for @medicineReminder.
  ///
  /// In en, this message translates to:
  /// **'Medicine Reminder'**
  String get medicineReminder;

  /// No description provided for @governmentServices.
  ///
  /// In en, this message translates to:
  /// **'Government Services'**
  String get governmentServices;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @emergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contacts'**
  String get emergencyContacts;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text Size'**
  String get textSize;

  /// No description provided for @voiceReadingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Voice Reading Speed'**
  String get voiceReadingSpeed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @safeMode.
  ///
  /// In en, this message translates to:
  /// **'Safe Mode'**
  String get safeMode;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @profilePlaceholderName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get profilePlaceholderName;

  /// No description provided for @profilePlaceholderPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number not available'**
  String get profilePlaceholderPhone;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get marathi;

  /// No description provided for @emergencyContactsSupport.
  ///
  /// In en, this message translates to:
  /// **'One-tap instant phone call'**
  String get emergencyContactsSupport;

  /// No description provided for @quickSettings.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings'**
  String get quickSettings;

  /// No description provided for @quickSettingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Easy to see and hear'**
  String get quickSettingsSupport;

  /// No description provided for @large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get large;

  /// No description provided for @extra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get extra;

  /// No description provided for @slowAndClear.
  ///
  /// In en, this message translates to:
  /// **'Slow & Clear'**
  String get slowAndClear;

  /// No description provided for @languageSupport.
  ///
  /// In en, this message translates to:
  /// **'English (Tap to switch to Hindi or Marathi)'**
  String get languageSupport;

  /// No description provided for @safeModeOn.
  ///
  /// In en, this message translates to:
  /// **'Safe Mode is ON'**
  String get safeModeOn;

  /// No description provided for @safeModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Sahara will never ask for bank PINs or OTPs. You are protected.'**
  String get safeModeDescription;

  /// No description provided for @contactAnanya.
  ///
  /// In en, this message translates to:
  /// **'Ananya (Daughter)'**
  String get contactAnanya;

  /// No description provided for @contactRahul.
  ///
  /// In en, this message translates to:
  /// **'Rahul (Son)'**
  String get contactRahul;

  /// No description provided for @contactAnanyaPhone.
  ///
  /// In en, this message translates to:
  /// **'+91 98111 22334'**
  String get contactAnanyaPhone;

  /// No description provided for @contactRahulPhone.
  ///
  /// In en, this message translates to:
  /// **'+91 98222 33445'**
  String get contactRahulPhone;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @logOutOfSahara.
  ///
  /// In en, this message translates to:
  /// **'Log Out of Sahara'**
  String get logOutOfSahara;

  /// No description provided for @saharaCompanion.
  ///
  /// In en, this message translates to:
  /// **'Sahara Companion'**
  String get saharaCompanion;

  /// No description provided for @chatSampleUserMessage.
  ///
  /// In en, this message translates to:
  /// **'Can you help me get started?'**
  String get chatSampleUserMessage;

  /// No description provided for @chatYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou;

  /// No description provided for @chatAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'I am here to help'**
  String get chatAssistantTitle;

  /// No description provided for @chatAssistantMessage.
  ///
  /// In en, this message translates to:
  /// **'Of course. Ask me a question and I will guide you with simple, clear information.'**
  String get chatAssistantMessage;

  /// No description provided for @chatDummyResponse.
  ///
  /// In en, this message translates to:
  /// **'I received your message. AI responses will be connected soon.'**
  String get chatDummyResponse;

  /// No description provided for @chatSafetyNote.
  ///
  /// In en, this message translates to:
  /// **'Safety note: Never share your PIN, password, or OTP in a chat.'**
  String get chatSafetyNote;

  /// No description provided for @chatSuggestedAction.
  ///
  /// In en, this message translates to:
  /// **'Show me an example'**
  String get chatSuggestedAction;

  /// No description provided for @listenAloud.
  ///
  /// In en, this message translates to:
  /// **'Listen Aloud'**
  String get listenAloud;

  /// No description provided for @chatStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'A simple way to begin:'**
  String get chatStepsTitle;

  /// No description provided for @chatStepOne.
  ///
  /// In en, this message translates to:
  /// **'Tell me what you would like help with.'**
  String get chatStepOne;

  /// No description provided for @chatStepTwo.
  ///
  /// In en, this message translates to:
  /// **'Choose an option or ask your question.'**
  String get chatStepTwo;

  /// No description provided for @chatSuggestionOne.
  ///
  /// In en, this message translates to:
  /// **'Explore services'**
  String get chatSuggestionOne;

  /// No description provided for @chatSuggestionTwo.
  ///
  /// In en, this message translates to:
  /// **'Learn how Sahara helps'**
  String get chatSuggestionTwo;

  /// No description provided for @chatSuggestionThree.
  ///
  /// In en, this message translates to:
  /// **'Safety tips'**
  String get chatSuggestionThree;

  /// No description provided for @suggestedActions.
  ///
  /// In en, this message translates to:
  /// **'Suggested actions:'**
  String get suggestedActions;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap to Speak'**
  String get tapToSpeak;

  /// No description provided for @speakSlowly.
  ///
  /// In en, this message translates to:
  /// **'Speak slowly in your language'**
  String get speakSlowly;

  /// No description provided for @typeYourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Type your question here...'**
  String get typeYourQuestion;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;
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
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
