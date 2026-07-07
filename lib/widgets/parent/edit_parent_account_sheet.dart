import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';

class EditParentAccountResult {
  const EditParentAccountResult({
    required this.email,
    this.password,
    required this.currentPassword,
  });

  final String email;
  final String? password;
  final String currentPassword;
}

class EditParentAccountSheet extends StatefulWidget {
  const EditParentAccountSheet({super.key, required this.email});

  final String email;

  @override
  State<EditParentAccountSheet> createState() => _EditParentAccountSheetState();
}

class _EditParentAccountSheetState extends State<EditParentAccountSheet> {
  late final TextEditingController _emailController;
  final _passwordController = TextEditingController();
  final _currentPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _currentPasswordController.dispose();
    super.dispose();
  }

  void _save() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final currentPassword = _currentPasswordController.text;

    if (email.isEmpty || currentPassword.isEmpty) return;
    if (password.isNotEmpty && password.length < 6) return;

    final emailChanged =
        email.toLowerCase() != widget.email.trim().toLowerCase();
    final passwordChanged = password.isNotEmpty;
    if (!emailChanged && !passwordChanged) {
      Navigator.of(context).pop();
      return;
    }

    Navigator.of(context).pop(
      EditParentAccountResult(
        email: email,
        password: password.isEmpty ? null : password,
        currentPassword: currentPassword,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.editParentAccount,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            decoration: InputDecoration(labelText: l10n.emailLabel),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: l10n.newPasswordLabel,
              hintText: l10n.passwordOptionalHint,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _currentPasswordController,
            obscureText: true,
            decoration: InputDecoration(labelText: l10n.currentPasswordLabel),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _save,
            child: Text(l10n.saveChanges),
          ),
        ],
      ),
    );
  }
}
