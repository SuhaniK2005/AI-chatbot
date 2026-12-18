import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key, required this.onLocaleChanged});
  final ValueChanged<Locale> onLocaleChanged;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const _languages = [
    _LanguageOption('English', 'EN', Locale('en')),
    _LanguageOption('हिन्दी', 'HI', Locale('hi')),
    _LanguageOption('मराठी', 'MR', Locale('mr')),
  ];
  final _phoneController = TextEditingController();
  final _phoneFocus = FocusNode();
  bool _isSendingCode = false;
  bool _hasAdvancedAuthFlow = false;

  String get _phoneDigits => _phoneController.text.replaceAll(' ', '');
  bool get _isValidPhone => _phoneDigits.length == 10;

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  Future<void> _pickLanguage(_LanguageOption selected) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showModalBottomSheet<_LanguageOption>(
      context: context,
      backgroundColor: SaharaColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.selectLanguage,
                    style: Theme.of(sheetContext).textTheme.headlineSmall),
                const SizedBox(height: 8),
                for (final language in _languages)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    minVerticalPadding: 12,
                    title: Text(language.label,
                        style: Theme.of(sheetContext).textTheme.titleLarge),
                    trailing: selected.code == language.code
                        ? const Icon(Icons.check,
                            color: SaharaColors.primary, size: 30)
                        : null,
                    onTap: () => Navigator.of(sheetContext).pop(language),
                  ),
              ]),
        ),
      ),
    );
    if (result != null && mounted) widget.onLocaleChanged(result.locale);
  }

  Future<void> _continue() async {
    if (!_isValidPhone) return _phoneFocus.requestFocus();
    FocusScope.of(context).unfocus();
    if (_isSendingCode) return;

    final phoneNumber = '+91$_phoneDigits';
    final auth = FirebaseAuth.instance;
    await auth.setLanguageCode(Localizations.localeOf(context).languageCode);
    if (!mounted) return;
    setState(() => _isSendingCode = true);

    if (kIsWeb) {
      await _sendCodeOnWeb(auth, phoneNumber);
      return;
    }

    try {
      await auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (credential) => _signInAutomatically(credential),
        verificationFailed: _showVerificationError,
        codeSent: (verificationId, resendToken) {
          _openOtpScreen(
            verificationId: verificationId,
            resendToken: resendToken,
            phoneNumber: phoneNumber,
          );
        },
        codeAutoRetrievalTimeout: (_) {
          // The SMS code remains valid; Firebase simply stopped trying to
          // retrieve it automatically. The OTP screen stays available.
        },
      );
    } on FirebaseAuthException catch (error) {
      _showVerificationError(error);
    } catch (_) {
      _showMessage('Unable to send a verification code. Please try again.');
      if (mounted) setState(() => _isSendingCode = false);
    }
  }

  Future<void> _sendCodeOnWeb(FirebaseAuth auth, String phoneNumber) async {
    try {
      // On web this displays Firebase's managed reCAPTCHA challenge before an
      // SMS is sent. It must finish successfully before navigating to OTP.
      final result = await auth.signInWithPhoneNumber(phoneNumber);
      _openOtpScreen(
        verificationId: result.verificationId,
        phoneNumber: phoneNumber,
      );
    } on FirebaseAuthException catch (error) {
      _showVerificationError(error);
    } catch (_) {
      _showMessage('Unable to complete reCAPTCHA. Please try again.');
      if (mounted) setState(() => _isSendingCode = false);
    }
  }

  Future<void> _signInAutomatically(PhoneAuthCredential credential) async {
    try {
      await FirebaseAuth.instance.signInWithCredential(credential);
      await _openHomeScreen();
    } on FirebaseAuthException catch (error) {
      _showVerificationError(error);
    } finally {
      if (mounted && !_hasAdvancedAuthFlow) {
        setState(() => _isSendingCode = false);
      }
    }
  }

  void _openOtpScreen({
    required String verificationId,
    required String phoneNumber,
    int? resendToken,
  }) {
    if (!mounted || _hasAdvancedAuthFlow) return;
    _hasAdvancedAuthFlow = true;
    setState(() => _isSendingCode = false);
    Navigator.of(context).pushNamed(
      SaharaRoutes.otp,
      arguments: OtpRouteArguments(
        phoneNumber: phoneNumber,
        verificationId: verificationId,
        resendToken: resendToken,
      ),
    );
  }

  Future<void> _openHomeScreen() async {
    if (!mounted || _hasAdvancedAuthFlow) return;
    _hasAdvancedAuthFlow = true;
    setState(() => _isSendingCode = false);
    await Navigator.of(context).pushNamedAndRemoveUntil(
      SaharaRoutes.home,
      (route) => false,
    );
  }

  void _showVerificationError(FirebaseAuthException error) {
    _showMessage(_messageForAuthError(error));
    if (mounted) setState(() => _isSendingCode = false);
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(message),
      ));
  }

  String _messageForAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-phone-number':
        return 'Enter a valid 10-digit Indian mobile number.';
      case 'network-request-failed':
        return 'Check your internet connection and try again.';
      case 'too-many-requests':
      case 'quota-exceeded':
        return 'Too many requests. Please wait before trying again.';
      case 'captcha-check-failed':
        return 'reCAPTCHA could not be verified. Please try again.';
      default:
        return error.message ??
            'Unable to send a verification code. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final selected = _languages.firstWhere(
      (language) =>
          language.locale.languageCode ==
          Localizations.localeOf(context).languageCode,
      orElse: () => _languages.first,
    );
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    return Scaffold(
      backgroundColor: SaharaColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
          child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(24, 24, 24, 32 + keyboardHeight),
        child: Center(
            child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                        alignment: Alignment.centerRight,
                        child: SaharaTextLink(
                            label: '${selected.label} · ${selected.code}',
                            onPressed: () => _pickLanguage(selected),
                            icon: Icons.language)),
                    const SizedBox(height: 32),
                    Text(l10n.welcomeTitle,
                        style: theme.textTheme.displaySmall
                            ?.copyWith(color: SaharaColors.primary)),
                    const SizedBox(height: 12),
                    Text(l10n.welcomeSubtitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                            color: SaharaColors.neutralMuted, height: 1.4)),
                    const SizedBox(height: 40),
                    Text(l10n.phoneNumber, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 10),
                    _PhoneNumberField(
                        controller: _phoneController,
                        focusNode: _phoneFocus,
                        onChanged: () => setState(() {}),
                        onSubmitted: _continue),
                    const SizedBox(height: 32),
                    PrimaryButton(
                        label: l10n.continueLabel,
                        icon: Icons.arrow_forward_rounded,
                        isBusy: _isSendingCode,
                        onPressed: _isValidPhone ? _continue : null),
                    const SizedBox(height: 28),
                    Text(l10n.termsNotice,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: SaharaColors.neutralMuted)),
                  ],
                ))),
      )),
    );
  }
}

class _LanguageOption {
  const _LanguageOption(this.label, this.code, this.locale);
  final String label;
  final String code;
  final Locale locale;
}

class _IndianPhoneFormatter extends TextInputFormatter {
  const _IndianPhoneFormatter();
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited =
        digits.substring(0, digits.length > 10 ? 10 : digits.length);
    final formatted = limited.length > 5
        ? '${limited.substring(0, 5)} ${limited.substring(5)}'
        : limited;
    return TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length));
  }
}

class _PhoneNumberField extends StatefulWidget {
  const _PhoneNumberField(
      {required this.controller,
      required this.focusNode,
      required this.onChanged,
      required this.onSubmitted});
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onChanged;
  final VoidCallback onSubmitted;
  @override
  State<_PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<_PhoneNumberField> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_updateFocusState);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_updateFocusState);
    super.dispose();
  }

  void _updateFocusState() => setState(() {});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final focused = widget.focusNode.hasFocus;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 72,
        decoration: BoxDecoration(
            color: SaharaColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: focused ? SaharaColors.primary : SaharaColors.border,
                width: focused ? 2.5 : 1.5)),
        child: Row(children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Semantics(
                  label: l10n.countryCodePlus91,
                  child: const ExcludeSemantics(
                      child: Text('+91',
                          style: TextStyle(
                              fontSize: 23, fontWeight: FontWeight.w700))))),
          Container(width: 1.5, height: 36, color: SaharaColors.border),
          Expanded(
              child: TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            scrollPadding: const EdgeInsets.only(bottom: 112),
            autofillHints: const [AutofillHints.telephoneNumber],
            inputFormatters: const [_IndianPhoneFormatter()],
            onChanged: (_) => widget.onChanged(),
            onSubmitted: (_) => widget.onSubmitted(),
            style: theme.textTheme.titleLarge?.copyWith(
                color: SaharaColors.neutral,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2),
            decoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                hintText: l10n.phoneNumberHint,
                counterText: ''),
          )),
        ]),
      ),
      const SizedBox(height: 8),
      Text(l10n.phoneNumberHelp,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: SaharaColors.neutralMuted)),
    ]);
  }
}
