import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../state/app_preferences.dart';
import '../theme/colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  var _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialized) return;
    _isInitialized = true;
    _nameController = TextEditingController(
      text: AppPreferencesScope.of(context).profileName,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    AppPreferencesScope.of(context).setProfileName(_nameController.text);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final phoneNumber = FirebaseAuth.instance.currentUser?.phoneNumber;
    return Scaffold(
      backgroundColor: SaharaColors.background,
      appBar: AppBar(title: Text(t.editProfile)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(labelText: t.name),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    initialValue: phoneNumber?.isNotEmpty == true
                        ? phoneNumber
                        : t.profilePlaceholderPhone,
                    readOnly: true,
                    decoration: InputDecoration(labelText: t.phoneNumber),
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: _save,
                    child: Text(t.save),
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
