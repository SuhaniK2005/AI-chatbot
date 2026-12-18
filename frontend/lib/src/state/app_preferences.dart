import 'package:flutter/material.dart';

/// Display preferences that are kept for the lifetime of the running app.
enum SaharaTextSize { normal, large, extra }

/// Stored now so voice output can use it when it is introduced later.
enum VoiceReadingSpeed { slowAndClear, normal }

class AppPreferences extends ChangeNotifier {
  Locale _locale = const Locale('en');
  SaharaTextSize _textSize = SaharaTextSize.normal;
  VoiceReadingSpeed _voiceReadingSpeed = VoiceReadingSpeed.slowAndClear;
  String _profileName = '';

  Locale get locale => _locale;
  SaharaTextSize get textSize => _textSize;
  VoiceReadingSpeed get voiceReadingSpeed => _voiceReadingSpeed;
  String get profileName => _profileName;

  double get textScaleFactor {
    switch (_textSize) {
      case SaharaTextSize.normal:
        return 1;
      case SaharaTextSize.large:
        return 1.15;
      case SaharaTextSize.extra:
        return 1.3;
    }
  }

  void setLocale(Locale locale) {
    if (_locale.languageCode == locale.languageCode) return;
    _locale = locale;
    notifyListeners();
  }

  void setTextSize(SaharaTextSize textSize) {
    if (_textSize == textSize) return;
    _textSize = textSize;
    notifyListeners();
  }

  void setVoiceReadingSpeed(VoiceReadingSpeed voiceReadingSpeed) {
    if (_voiceReadingSpeed == voiceReadingSpeed) return;
    _voiceReadingSpeed = voiceReadingSpeed;
    notifyListeners();
  }

  void setProfileName(String profileName) {
    final trimmedName = profileName.trim();
    if (_profileName == trimmedName) return;
    _profileName = trimmedName;
    notifyListeners();
  }
}

/// Makes the session preferences available to every existing app route.
class AppPreferencesScope extends InheritedNotifier<AppPreferences> {
  const AppPreferencesScope({
    super.key,
    required AppPreferences preferences,
    required super.child,
  }) : super(notifier: preferences);

  static AppPreferences of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppPreferencesScope>();
    assert(scope != null, 'AppPreferencesScope is missing from the widget tree.');
    return scope!.notifier!;
  }
}
