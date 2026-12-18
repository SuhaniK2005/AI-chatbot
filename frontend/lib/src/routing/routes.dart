/// Route names for the SAHARA onboarding flow.
class SaharaRoutes {
  const SaharaRoutes._();

  static const splash = '/';
  static const welcome = '/welcome';
  static const otp = '/otp';
  static const home = '/home';
  static const chat = '/chat';
  static const settings = '/settings';
}

/// Data Firebase returns after an SMS verification request is accepted.
///
/// On Android and iOS, [resendToken] is supplied by `verifyPhoneNumber` and
/// is used to force a subsequent SMS to be sent. Web does not expose a resend
/// token because each resend is protected by a new reCAPTCHA challenge.
class OtpRouteArguments {
  const OtpRouteArguments({
    required this.phoneNumber,
    required this.verificationId,
    this.resendToken,
  });

  final String phoneNumber;
  final String verificationId;
  final int? resendToken;
}
