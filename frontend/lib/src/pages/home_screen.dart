import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/colors.dart';
import '../widgets/sahara_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Timer _clockTimer;

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) {
        if (mounted) setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final services = <_ServiceItem>[
      _ServiceItem(
        label: l10n.bankingAndPension,
        icon: Icons.account_balance_rounded,
        backgroundColor: SaharaColors.primarySoft,
        iconColor: SaharaColors.primary,
      ),
      _ServiceItem(
        label: l10n.payBills,
        icon: Icons.receipt_long_rounded,
        backgroundColor: const Color(0xFFF1ECEC),
        iconColor: SaharaColors.tertiary,
      ),
      _ServiceItem(
        label: l10n.medicineReminder,
        icon: Icons.medication_rounded,
        backgroundColor: const Color(0xFFDDF6E7),
        iconColor: SaharaColors.secondary,
      ),
      _ServiceItem(
        label: l10n.governmentServices,
        icon: Icons.policy_rounded,
        backgroundColor: const Color(0xFFF0EDEE),
        iconColor: SaharaColors.primary,
      ),
    ];

    return Scaffold(
      backgroundColor: SaharaColors.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              // Leave a clear scrollable runway beneath the final card so the
              // floating dock never hides content.
              padding: const EdgeInsets.only(bottom: 184),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HomeHeaderSurface(l10n: l10n),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _GreetingCard(
                              timestamp: l10n.homeDateTime(
                                DateFormat('EEE, MMM d, h:mm a', localeTag)
                                    .format(now),
                              ),
                              greeting: _greetingForTime(l10n, now),
                              supportingText: l10n.homeGreetingSupport,
                            ),
                            const SizedBox(height: 28),
                            Text(
                              l10n.dailyServices,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    color: SaharaColors.neutral,
                                  ),
                            ),
                            const SizedBox(height: 20),
                            for (final service in services) ...[
                              _ServiceCard(item: service),
                              const SizedBox(height: 16),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const _FloatingHomeNav(),
          ],
        ),
      ),
    );
  }

  String _greetingForTime(AppLocalizations l10n, DateTime now) {
    final hour = now.hour;
    if (hour >= 5 && hour < 12) {
      return l10n.goodMorning;
    }
    if (hour >= 12 && hour < 17) {
      return l10n.goodAfternoon;
    }
    if (hour >= 17 && hour < 21) {
      return l10n.goodEvening;
    }
    return l10n.goodNight;
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SaharaLogo(size: 50, placeholderLabel: false),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.home,
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: SaharaColors.neutral,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        _SosButton(
          backgroundColor: SaharaColors.tertiary,
          foregroundColor: SaharaColors.surface,
          shadowColor: SaharaColors.tertiary.withValues(alpha: 0.24),
          onPressed: () {},
          label: l10n.sos,
          labelStyle: theme.textTheme.titleMedium?.copyWith(
            color: SaharaColors.surface,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _HomeHeaderSurface extends StatelessWidget {
  const _HomeHeaderSurface({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
      decoration: BoxDecoration(
        color: SaharaColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: _HomeHeader(l10n: l10n),
        ),
      ),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  const _GreetingCard({
    required this.timestamp,
    required this.greeting,
    required this.supportingText,
  });

  final String timestamp;
  final String greeting;
  final String supportingText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
      decoration: BoxDecoration(
        color: SaharaColors.backgroundCard,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -40,
            child: Container(
              width: 118,
              height: 118,
              decoration: const BoxDecoration(
                color: Color(0xFFE8ECFB),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                timestamp,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: SaharaColors.neutralMuted,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                greeting,
                style: theme.textTheme.displaySmall?.copyWith(
                  color: SaharaColors.neutral,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Text(
                  supportingText,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: SaharaColors.neutralMuted,
                    height: 1.45,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.item});

  final _ServiceItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: () {},
        child: Ink(
          decoration: BoxDecoration(
            color: SaharaColors.backgroundCard,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: item.backgroundColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item.icon, size: 34, color: item.iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.label,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: SaharaColors.neutral,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 40,
                  color: SaharaColors.neutralSoft,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingHomeNav extends StatelessWidget {
  const _FloatingHomeNav();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Positioned(
      left: 20,
      right: 20,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: SaharaColors.surface,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _DockItem(
                      label: l10n.home,
                      icon: Icons.home_outlined,
                      selected: true,
                      onTap: () {},
                    ),
                  ),
                  Expanded(
                    child: _DockItem(
                      label: l10n.chat,
                      icon: Icons.chat_bubble_outline_rounded,
                      onTap: () => Navigator.of(
                        context,
                      ).pushReplacementNamed(SaharaRoutes.chat),
                    ),
                  ),
                  Expanded(
                    child: _DockItem(
                      label: l10n.settings,
                      icon: Icons.settings_outlined,
                      onTap: () => Navigator.of(
                        context,
                      ).pushReplacementNamed(SaharaRoutes.settings),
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

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.label,
    required this.icon,
    required this.onTap,
    this.selected = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor =
        selected ? SaharaColors.primary : Colors.transparent;
    final foregroundColor =
        selected ? SaharaColors.surface : SaharaColors.neutralMuted;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(32),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 24, color: foregroundColor),
                const SizedBox(width: 7),
                Text(
                  label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: foregroundColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SosButton extends StatelessWidget {
  const _SosButton({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.shadowColor,
    required this.onPressed,
    required this.label,
    required this.labelStyle,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final Color shadowColor;
  final VoidCallback onPressed;
  final String label;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SizedBox(
        width: 116,
        height: 52,
        child: Material(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(28),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(28),
            child: Semantics(
              button: true,
              label: label,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '✱',
                    style: TextStyle(
                      color: foregroundColor,
                      fontSize: 0,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                  const SizedBox.shrink(),
                  Text(label, style: labelStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ServiceItem {
  const _ServiceItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
}
