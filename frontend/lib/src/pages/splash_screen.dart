import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/colors.dart';

/// First screen shown on app launch.
///
/// A calm, warm splash with the SAHARA logo, name, tagline, and a
/// subtle loading indicator. After a short pause it auto-navigates to
/// the Welcome/Login screen — no user interaction required.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const Duration _splashDuration = Duration(milliseconds: 2200);

  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(_splashDuration, () {
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed(SaharaRoutes.welcome);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: SaharaColors.splashBackground,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(flex: 2),
                        // This artwork includes generous transparent canvas
                        // around the mark. Scale the artwork inside the same
                        // 200px splash area so its visible logo keeps the
                        // previous visual size without adding a background.
                        SizedBox(
                          width: 200,
                          height: 200,
                          child: ClipRect(
                            child: Transform.translate(
                              offset: const Offset(0, 40),
                              child: Transform.scale(
                                scale: 2.8,
                                child: Image.asset(
                                  'assets/images/SaharaLogo.png',
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          'SAHARA',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displayMedium?.copyWith(
                            color: SaharaColors.tertiary,
                            letterSpacing: 8,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.splashTagline,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: SaharaColors.neutralMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(flex: 2),
                        const SizedBox(
                          width: 36,
                          height: 36,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              SaharaColors.tertiary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          l10n.splashEasyLiving,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: SaharaColors.neutralMuted,
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
