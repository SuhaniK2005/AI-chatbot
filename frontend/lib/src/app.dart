import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../l10n/app_localizations.dart';
import 'pages/home_screen.dart';
import 'pages/chat_screen.dart';
import 'pages/otp_screen.dart';
import 'pages/settings_screen.dart';
import 'pages/splash_screen.dart';
import 'pages/welcome_screen.dart';
import 'routing/routes.dart';
import 'state/app_preferences.dart';
import 'theme/app_theme.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _preferences = AppPreferences();

  void _setLocale(Locale locale) {
    _preferences.setLocale(locale);
  }

  @override
  void dispose() {
    _preferences.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPreferencesScope(
      preferences: _preferences,
      child: AnimatedBuilder(
        animation: _preferences,
        builder: (context, _) => MaterialApp(
          title: 'SAHARA',
          debugShowCheckedModeBanner: false,
          theme: SaharaTheme.light(
            textScaleFactor: _preferences.textScaleFactor,
          ),
          locale: _preferences.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          initialRoute: SaharaRoutes.splash,
          onGenerateRoute: _onGenerateRoute,
        ),
      ),
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SaharaRoutes.splash:
        return _fadeRoute(const SplashScreen(), settings);
      case SaharaRoutes.welcome:
        return _fadeRoute(
          WelcomeScreen(onLocaleChanged: _setLocale),
          settings,
        );
      case SaharaRoutes.otp:
        final arguments = settings.arguments is OtpRouteArguments
            ? settings.arguments as OtpRouteArguments
            : null;
        if (arguments == null) {
          return _fadeRoute(
            WelcomeScreen(onLocaleChanged: _setLocale),
            settings,
          );
        }
        return _slideRoute(
          OtpScreen(
            phoneNumber: arguments.phoneNumber,
            verificationId: arguments.verificationId,
            resendToken: arguments.resendToken,
          ),
          settings,
        );
      case SaharaRoutes.home:
        return _fadeRoute(const HomeScreen(), settings);
      case SaharaRoutes.chat:
        return _fadeRoute(const ChatScreen(), settings);
      case SaharaRoutes.settings:
        return _fadeRoute(const SettingsScreen(), settings);
    }
    return null;
  }

  static Route<T> _fadeRoute<T>(Widget page, RouteSettings settings) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static Route<T> _slideRoute<T>(Widget page, RouteSettings settings) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (_, animation, __, child) {
        final offset = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(animation);
        return SlideTransition(position: offset, child: child);
      },
    );
  }
}
