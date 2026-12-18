import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../routing/routes.dart';
import '../state/app_preferences.dart';
import '../theme/colors.dart';
import '../widgets/sahara_logo.dart';
import 'edit_profile_screen.dart';

/// Session settings for Sahara. Profile and contact actions remain UI-only.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final List<_EmergencyContact> _contacts = [];

  Future<void> _editContact([_EmergencyContact? contact]) async {
    final result = await showDialog<_EmergencyContact>(
      context: context,
      builder: (_) => _ContactDialog(contact: contact),
    );
    if (result == null || !mounted) return;

    setState(() {
      if (contact == null) {
        _contacts.add(result);
      } else {
        _contacts[_contacts.indexOf(contact)] = result;
      }
    });
  }

  void _deleteContact(_EmergencyContact contact) {
    setState(() => _contacts.remove(contact));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final preferences = AppPreferencesScope.of(context);
    return Scaffold(
        backgroundColor: SaharaColors.background,
        body: SafeArea(
            bottom: false,
            child: Stack(children: [
              SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 184),
                  child: Column(children: [
                    _Header(t),
                    Center(
                        child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 760),
                            child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 20, 20, 0),
                                child: Column(children: [
                                  _Profile(
                                      t,
                                      preferences.profileName,
                                      FirebaseAuth
                                          .instance.currentUser?.phoneNumber),
                                  const SizedBox(height: 24),
                                  _Contacts(
                                    t: t,
                                    contacts: _contacts,
                                    onAdd: _editContact,
                                    onEdit: _editContact,
                                    onDelete: _deleteContact,
                                  ),
                                  const SizedBox(height: 24),
                                  _Quick(t),
                                  const SizedBox(height: 24),
                                  _Safe(t),
                                  const SizedBox(height: 24),
                                  _Logout(t.logOutOfSahara),
                                ])))),
                  ])),
              const _Dock(),
            ])));
  }
}

class _Header extends StatelessWidget {
  const _Header(this.t);
  final AppLocalizations t;
  @override
  Widget build(BuildContext c) => Container(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
      decoration: BoxDecoration(color: SaharaColors.surface, boxShadow: [
        BoxShadow(
            color: Colors.black.withValues(alpha: .09),
            blurRadius: 8,
            offset: const Offset(0, 3))
      ]),
      child: Center(
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Row(children: [
                const SaharaLogo(size: 50, placeholderLabel: false),
                const SizedBox(width: 14),
                Expanded(
                    child: Text(t.settings,
                        style: Theme.of(c)
                            .textTheme
                            .displaySmall
                            ?.copyWith(color: SaharaColors.neutral))),
                _Sos(t.sos)
              ]))));
}

class _Card extends StatelessWidget {
  const _Card(this.child);
  final Widget child;
  @override
  Widget build(BuildContext c) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
          color: SaharaColors.surface, borderRadius: BorderRadius.circular(18)),
      child: child);
}

class _Profile extends StatelessWidget {
  const _Profile(this.t, this.name, this.phoneNumber);
  final AppLocalizations t;
  final String name;
  final String? phoneNumber;
  @override
  Widget build(BuildContext c) => _Card(Column(children: [
        Stack(clipBehavior: Clip.none, children: [
          const CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFD5E3E9),
              child: Icon(Icons.person_rounded,
                  size: 66, color: SaharaColors.neutralMuted)),
          Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                      color: SaharaColors.secondary, shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded,
                      color: SaharaColors.surface)))
        ]),
        const SizedBox(height: 22),
        Text(name.isNotEmpty ? name : t.profilePlaceholderName,
            style: Theme.of(c)
                .textTheme
                .headlineMedium
                ?.copyWith(color: SaharaColors.neutral)),
        const SizedBox(height: 8),
        Text(
            phoneNumber?.isNotEmpty == true
                ? phoneNumber!
                : t.profilePlaceholderPhone,
            style: Theme.of(c)
                .textTheme
                .titleLarge
                ?.copyWith(color: SaharaColors.neutralMuted)),
        const SizedBox(height: 26),
        SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
                onPressed: () => Navigator.of(c).push(MaterialPageRoute(
                    builder: (_) => const EditProfileScreen())),
                icon: const Icon(Icons.edit_rounded),
                label: Text(t.editProfile),
                style: _buttonStyle(
                    c, const Color(0xFFEAE7E8), SaharaColors.primary)))
      ]));
}

class _Contacts extends StatelessWidget {
  const _Contacts({
    required this.t,
    required this.contacts,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });

  final AppLocalizations t;
  final List<_EmergencyContact> contacts;
  final VoidCallback onAdd;
  final ValueChanged<_EmergencyContact> onEdit;
  final ValueChanged<_EmergencyContact> onDelete;

  @override
  Widget build(BuildContext c) =>
      _Card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Title(
            Icons.phone_in_talk_rounded,
            t.emergencyContacts,
            t.emergencyContactsSupport,
            SaharaColors.tertiarySoft,
            SaharaColors.tertiary),
        const SizedBox(height: 24),
        if (contacts.isEmpty)
          Text('No emergency contacts added yet.',
              style: Theme.of(c)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: SaharaColors.neutralMuted))
        else
          for (final contact in contacts) ...[
            _Contact(
              contact: contact,
              call: t.call,
              onEdit: () => onEdit(contact),
              onDelete: () => onDelete(contact),
            ),
            const SizedBox(height: 12),
          ],
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Emergency Contact'),
            style: _buttonStyle(
              c,
              const Color(0xFFEAE7E8),
              SaharaColors.tertiary,
            ),
          ),
        )
      ]));
}

class _Title extends StatelessWidget {
  const _Title(this.icon, this.title, this.subtitle, this.accent, this.color);
  final IconData icon;
  final String title, subtitle;
  final Color accent, color;
  @override
  Widget build(BuildContext c) =>
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CircleAvatar(
            radius: 26,
            backgroundColor: accent,
            child: Icon(icon, color: color, size: 27)),
        const SizedBox(width: 13),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: Theme.of(c)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(color: SaharaColors.neutral)),
          const SizedBox(height: 2),
          Text(subtitle,
              style: Theme.of(c)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: SaharaColors.neutralMuted))
        ]))
      ]);
}

class _Contact extends StatelessWidget {
  const _Contact({
    required this.contact,
    required this.call,
    required this.onEdit,
    required this.onDelete,
  });

  final _EmergencyContact contact;
  final String call;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext c) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 22),
      decoration: BoxDecoration(
          color: const Color(0xFFF5F2F2),
          borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(contact.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(c)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: SaharaColors.neutral)),
          Text(contact.relationship,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(c)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: SaharaColors.neutralMuted)),
                Text(
                contact.phoneNumber,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(c)
                .textTheme
                .bodyLarge
                ?.copyWith(color: SaharaColors.neutralMuted),
                ),
        ])),
        SizedBox(
          height: 48,
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.phone_rounded, size: 19),
            label: Text(call),
            style: FilledButton.styleFrom(
              backgroundColor: SaharaColors.secondary,
              minimumSize: Size.zero,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
        ),
        PopupMenuButton<_ContactAction>(
          icon: const Icon(Icons.more_vert_rounded),
          onSelected: (action) {
            if (action == _ContactAction.edit) onEdit();
            if (action == _ContactAction.delete) onDelete();
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: _ContactAction.edit, child: Text('Edit')),
            PopupMenuItem(
              value: _ContactAction.delete,
              child: Text('Delete'),
            ),
          ],
        ),
      ]));
}

enum _ContactAction { edit, delete }

class _EmergencyContact {
  const _EmergencyContact({
    required this.name,
    required this.relationship,
    required this.phoneNumber,
  });

  final String name;
  final String relationship;
  final String phoneNumber;
}

class _ContactDialog extends StatefulWidget {
  const _ContactDialog({this.contact});

  final _EmergencyContact? contact;

  @override
  State<_ContactDialog> createState() => _ContactDialogState();
}

class _ContactDialogState extends State<_ContactDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _relationshipController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.contact?.name);
    _relationshipController =
        TextEditingController(text: widget.contact?.relationship);
    _phoneController = TextEditingController(text: widget.contact?.phoneNumber);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _relationshipController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    final relationship = _relationshipController.text.trim();
    final phoneNumber = _phoneController.text.trim();
    if (name.isEmpty || relationship.isEmpty || phoneNumber.isEmpty) return;

    Navigator.of(context).pop(_EmergencyContact(
      name: name,
      relationship: relationship,
      phoneNumber: phoneNumber,
    ));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.contact == null
            ? 'Add Emergency Contact'
            : 'Edit Emergency Contact'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Contact name'),
              ),
              TextField(
                controller: _relationshipController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Relationship'),
              ),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(onPressed: _save, child: const Text('Save')),
        ],
      );
}

class _Quick extends StatelessWidget {
  const _Quick(this.t);
  final AppLocalizations t;
  @override
  Widget build(BuildContext c) {
    final preferences = AppPreferencesScope.of(c);
    return _Card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Title(Icons.tune_rounded, t.quickSettings, t.quickSettingsSupport,
            const Color(0xFFDDE5FF), SaharaColors.primary),
        const SizedBox(height: 24),
        _Choices(Icons.format_size_rounded, t.textSize,
            [
              _Pick(t.normal,
                  selected: preferences.textSize == SaharaTextSize.normal,
                  onTap: () =>
                      preferences.setTextSize(SaharaTextSize.normal)),
              _Pick(t.large,
                  selected: preferences.textSize == SaharaTextSize.large,
                  onTap: () =>
                      preferences.setTextSize(SaharaTextSize.large)),
              _Pick(t.extra,
                  selected: preferences.textSize == SaharaTextSize.extra,
                  onTap: () =>
                      preferences.setTextSize(SaharaTextSize.extra)),
            ]),
        const SizedBox(height: 20),
        _Choices(Icons.hearing_rounded, t.voiceReadingSpeed,
            [
              _Pick(t.slowAndClear,
                  selected: preferences.voiceReadingSpeed ==
                      VoiceReadingSpeed.slowAndClear,
                  onTap: () => preferences.setVoiceReadingSpeed(
                      VoiceReadingSpeed.slowAndClear)),
              _Pick(t.normal,
                  selected:
                      preferences.voiceReadingSpeed == VoiceReadingSpeed.normal,
                  onTap: () =>
                      preferences.setVoiceReadingSpeed(VoiceReadingSpeed.normal)),
            ]),
        const SizedBox(height: 20),
        _Language(t, preferences.locale,
            (locale) => preferences.setLocale(locale))
      ]));
  }
}

class _Choices extends StatelessWidget {
  const _Choices(this.icon, this.label, this.items);
  final IconData icon;
  final String label;
  final List<_Pick> items;
  @override
  Widget build(BuildContext c) => Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
          color: const Color(0xFFF5F2F2),
          borderRadius: BorderRadius.circular(9)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, color: SaharaColors.primary, size: 26),
          const SizedBox(width: 7),
          Expanded(
              child: Text(label,
                  style: Theme.of(c)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: SaharaColors.neutral)))
        ]),
        const SizedBox(height: 14),
        Row(children: [
          for (final i in items)
            Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: i))
        ])
      ]));
}

class _Pick extends StatelessWidget {
  const _Pick(this.label, {required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext c) => Material(
      color: selected ? SaharaColors.primary : const Color(0xFFE9E6E7),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
              child: Center(
                  child: FittedBox(
                      child: Text(label,
                          style: Theme.of(c).textTheme.titleMedium?.copyWith(
                              color: selected
                                  ? SaharaColors.surface
                                  : SaharaColors.neutral,
                              fontWeight: FontWeight.w800)))))));
}

class _Language extends StatelessWidget {
  const _Language(this.t, this.selectedLocale, this.onLocaleSelected);
  final AppLocalizations t;
  final Locale selectedLocale;
  final ValueChanged<Locale> onLocaleSelected;

  static const _languages = [
    _LanguageOption('English', Locale('en')),
    _LanguageOption('हिन्दी', Locale('hi')),
    _LanguageOption('मराठी', Locale('mr')),
  ];

  Future<void> _pickLanguage(BuildContext context) async {
    final selected = await showModalBottomSheet<_LanguageOption>(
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
              Text(t.selectLanguage,
                  style: Theme.of(sheetContext).textTheme.headlineSmall),
              const SizedBox(height: 8),
              for (final language in _languages)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  minVerticalPadding: 12,
                  title: Text(language.label,
                      style: Theme.of(sheetContext).textTheme.titleLarge),
                  trailing: selectedLocale.languageCode ==
                          language.locale.languageCode
                      ? const Icon(Icons.check,
                          color: SaharaColors.primary, size: 30)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(language),
                ),
            ],
          ),
        ),
      ),
    );
    if (selected != null) onLocaleSelected(selected.locale);
  }

  @override
  Widget build(BuildContext c) => Material(
      color: const Color(0xFFF5F2F2),
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
          onTap: () => _pickLanguage(c),
          borderRadius: BorderRadius.circular(9),
          child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                const Icon(Icons.language_rounded,
                    color: SaharaColors.primary, size: 32),
                const SizedBox(width: 13),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(t.language,
                          style: Theme.of(c)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: SaharaColors.neutral)),
                      Text(_selectedLanguageLabel,
                          style: Theme.of(c)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: SaharaColors.neutralMuted))
                    ])),
                const Icon(Icons.arrow_forward_rounded,
                    color: SaharaColors.primary, size: 33)
              ]))));

  String get _selectedLanguageLabel => _languages
      .firstWhere((language) =>
          language.locale.languageCode == selectedLocale.languageCode)
      .label;
}

class _LanguageOption {
  const _LanguageOption(this.label, this.locale);
  final String label;
  final Locale locale;
}

class _Safe extends StatelessWidget {
  const _Safe(this.t);
  final AppLocalizations t;
  @override
  Widget build(BuildContext c) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: const Color(0xFFA6F1CE),
          borderRadius: BorderRadius.circular(13)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Icon(Icons.verified_user_rounded,
            color: SaharaColors.secondary, size: 38),
        const SizedBox(width: 15),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t.safeModeOn,
              style: Theme.of(c).textTheme.titleLarge?.copyWith(
                  color: SaharaColors.secondary, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(t.safeModeDescription,
              style: Theme.of(c)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: SaharaColors.secondary, height: 1.5))
        ]))
      ]));
}

class _Logout extends StatelessWidget {
  const _Logout(this.label);
  final String label;
  @override
  Widget build(BuildContext c) => SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            if (!c.mounted) return;
            Navigator.of(c).pushNamedAndRemoveUntil(
                SaharaRoutes.welcome, (route) => false);
          },
          icon: const Icon(Icons.logout_rounded),
          label: Text(label),
          style:
              _buttonStyle(c, const Color(0xFFEAE7E8), SaharaColors.tertiary)));
}

ButtonStyle _buttonStyle(BuildContext c, Color bg, Color fg) =>
    FilledButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        padding: const EdgeInsets.symmetric(vertical: 17),
        textStyle: Theme.of(c)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.w800));

class _Dock extends StatelessWidget {
  const _Dock();
  @override
  Widget build(BuildContext c) {
    final t = AppLocalizations.of(c)!;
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
                                  color: Colors.black.withValues(alpha: .12),
                                  blurRadius: 24,
                                  offset: const Offset(0, 10))
                            ]),
                        child: Row(children: [
                          Expanded(
                              child: _Nav(
                                  t.home,
                                  Icons.home_outlined,
                                  () => Navigator.of(c).pushReplacementNamed(
                                      SaharaRoutes.home))),
                          Expanded(
                              child: _Nav(
                                  t.chat,
                                  Icons.chat_bubble_outline_rounded,
                                  () => Navigator.of(c).pushReplacementNamed(
                                      SaharaRoutes.chat))),
                          Expanded(
                              child: _Nav(t.settings, Icons.settings_outlined,
                                  () {}, true))
                        ]))))));
  }
}

class _Nav extends StatelessWidget {
  const _Nav(this.label, this.icon, this.tap, [this.selected = false]);
  final String label;
  final IconData icon;
  final VoidCallback tap;
  final bool selected;
  @override
  Widget build(BuildContext c) {
    final color = selected ? SaharaColors.surface : SaharaColors.neutralMuted;
    return Material(
        color: Colors.transparent,
        child: InkWell(
            onTap: tap,
            borderRadius: BorderRadius.circular(32),
            child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
                decoration: BoxDecoration(
                    color: selected ? SaharaColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(32)),
                child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, size: 24, color: color),
                          const SizedBox(width: 7),
                          Text(label,
                              style: Theme.of(c)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      color: color,
                                      fontWeight: FontWeight.w800))
                        ])))));
  }
}

class _Sos extends StatelessWidget {
  const _Sos(this.label);
  final String label;
  @override
  Widget build(BuildContext c) => DecoratedBox(
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(28), boxShadow: [
        BoxShadow(
            color: SaharaColors.tertiary.withValues(alpha: .24),
            blurRadius: 18,
            offset: const Offset(0, 8))
      ]),
      child: SizedBox(
          width: 116,
          height: 52,
          child: Material(
              color: SaharaColors.tertiary,
              borderRadius: BorderRadius.circular(28),
              child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(28),
                  child: Center(
                      child: Text(label,
                          style: Theme.of(c).textTheme.titleMedium?.copyWith(
                              color: SaharaColors.surface,
                              fontWeight: FontWeight.w800)))))));
}
