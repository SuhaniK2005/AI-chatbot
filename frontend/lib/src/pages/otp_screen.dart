import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link.dart';

/// Confirms an SMS code requested by Firebase Phone Authentication.
class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
    this.resendToken,
  });

  final String phoneNumber;
  final String verificationId;
  final int? resendToken;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _otpLength = 6;
  static const _resendCooldown = Duration(seconds: 30);

  final _otpController = TextEditingController();
  final _otpFocus = FocusNode();
  Timer? _resendTimer;
  late String _verificationId;
  int? _resendToken;
  bool _busy = false;
  bool _isResending = false;
  int _resendSeconds = _resendCooldown.inSeconds;

  bool get _isComplete => _otpController.text.length == _otpLength;
  bool get _resendAvailable => _resendSeconds == 0 && !_isResending;

  @override
  void initState() {
    super.initState();
    _verificationId = widget.verificationId;
    _resendToken = widget.resendToken;
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _otpController.dispose();
    _otpFocus.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    _resendSeconds = _resendCooldown.inSeconds;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_resendSeconds <= 1) {
          _resendSeconds = 0;
          timer.cancel();
        } else {
          _resendSeconds--;
        }
      });
    });
  }

  Future<void> _verify() async {
    if (!_isComplete || _busy || _isResending) return;
    setState(() => _busy = true);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId,
        smsCode: _otpController.text,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      if (!mounted) return;
      _openHomeScreen();
    } on FirebaseAuthException catch (error) {
      _showMessage(_messageForAuthError(error));
    } catch (_) {
      _showMessage('Unable to verify the code. Please try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resend() async {
    if (!_resendAvailable || _busy) return;
    _otpController.clear();
    _otpFocus.requestFocus();
    setState(() => _isResending = true);

    final auth = FirebaseAuth.instance;
    await auth.setLanguageCode(Localizations.localeOf(context).languageCode);
    if (!mounted) return;

    if (kIsWeb) {
      await _resendOnWeb(auth);
      return;
    }

    try {
      await auth.verifyPhoneNumber(
        phoneNumber: widget.phoneNumber,
        forceResendingToken: _resendToken,
        verificationCompleted: _signInAutomatically,
        verificationFailed: _handleResendFailure,
        codeSent: (verificationId, resendToken) {
          if (!mounted) return;
          setState(() {
            _verificationId = verificationId;
            _resendToken = resendToken;
            _isResending = false;
          });
          _startResendTimer();
          _showMessage(AppLocalizations.of(context)!.newCodeSent);
        },
        codeAutoRetrievalTimeout: (verificationId) {
          if (mounted) setState(() => _verificationId = verificationId);
        },
      );
    } on FirebaseAuthException catch (error) {
      _handleResendFailure(error);
    } catch (_) {
      _finishResendWithError('Unable to resend the code. Please try again.');
    }
  }

  Future<void> _resendOnWeb(FirebaseAuth auth) async {
    try {
      // Firebase presents its managed reCAPTCHA for each web resend request.
      final result = await auth.signInWithPhoneNumber(widget.phoneNumber);
      if (!mounted) return;
      setState(() {
        _verificationId = result.verificationId;
        _resendToken = null;
        _isResending = false;
      });
      _startResendTimer();
      _showMessage(AppLocalizations.of(context)!.newCodeSent);
    } on FirebaseAuthException catch (error) {
      _handleResendFailure(error);
    } catch (_) {
      _finishResendWithError('Unable to complete reCAPTCHA. Please try again.');
    }
  }

  Future<void> _signInAutomatically(PhoneAuthCredential credential) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _isResending = false;
    });
    try {
      await FirebaseAuth.instance.signInWithCredential(credential);
      if (mounted) _openHomeScreen();
    } on FirebaseAuthException catch (error) {
      if (mounted) _showMessage(_messageForAuthError(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _handleResendFailure(FirebaseAuthException error) {
    _finishResendWithError(_messageForAuthError(error));
  }

  void _finishResendWithError(String message) {
    if (!mounted) return;
    setState(() => _isResending = false);
    _showMessage(message);
  }

  String _messageForAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-verification-code':
        return 'That verification code is incorrect. Please try again.';
      case 'session-expired':
      case 'invalid-verification-id':
        return 'This code has expired. Please request a new code.';
      case 'network-request-failed':
        return 'Check your internet connection and try again.';
      case 'too-many-requests':
      case 'quota-exceeded':
        return 'Too many requests. Please wait before trying again.';
      case 'captcha-check-failed':
        return 'reCAPTCHA could not be verified. Please try again.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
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

  void _returnToWelcome() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      SaharaRoutes.welcome,
      (route) => false,
    );
  }

  void _openHomeScreen() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      SaharaRoutes.home,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: SaharaColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          tooltip: l10n.backToPhoneNumber,
          onPressed: _returnToWelcome,
        ),
        title: Text(l10n.verifyYourPhone, style: theme.textTheme.titleLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.sms_outlined,
                      size: 64, color: SaharaColors.primary),
                  const SizedBox(height: 28),
                  Text(
                    l10n.verifyYourPhoneNumber,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: SaharaColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.otpSentTo(widget.phoneNumber),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: SaharaColors.neutralMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 36),
                  Text(l10n.verificationCode,
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _otpController,
                    focusNode: _otpFocus,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(_otpLength),
                    ],
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) => _verify(),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: SaharaColors.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 12,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.otpHint,
                      counterText: '',
                      helperText: l10n.enterAllDigits,
                    ),
                    maxLength: _otpLength,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: l10n.verify,
                    icon: Icons.check_circle_rounded,
                    isBusy: _busy,
                    onPressed: _isComplete && !_isResending ? _verify : null,
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: _isResending
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : _resendAvailable
                            ? SaharaTextLink(
                                label: l10n.resendOtp, onPressed: _resend)
                            : Text(
                                l10n.resendOtpIn(
                                  _resendSeconds.toString().padLeft(2, '0'),
                                ),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: SaharaColors.neutralSoft,
                                ),
                              ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: SaharaTextLink(
                      label: l10n.changePhoneNumber,
                      onPressed: _returnToWelcome,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
