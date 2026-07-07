import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_account.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';
import 'package:gift_box/widgets/common/language_toggle.dart';
import 'package:gift_box/state/app_controller.dart';
import 'package:gift_box/widgets/parent/edit_child_sheet.dart';
import 'package:gift_box/widgets/parent/edit_parent_account_sheet.dart';
import 'package:image_picker/image_picker.dart';

class ParentFamilyScreen extends StatefulWidget {
  const ParentFamilyScreen({super.key});

  @override
  State<ParentFamilyScreen> createState() => _ParentFamilyScreenState();
}

class _ParentFamilyScreenState extends State<ParentFamilyScreen> {
  bool _showForm = false;
  String? _avatarPath;
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _pinController = TextEditingController();
  final _imagePicker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      if (image == null || !mounted) return;
      setState(() => _avatarPath = image.path);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pluginRestartRequired)),
      );
    }
  }

  void _removePhoto() {
    setState(() => _avatarPath = null);
  }

  void _resetForm() {
    _nameController.clear();
    _usernameController.clear();
    _pinController.clear();
    setState(() {
      _showForm = false;
      _avatarPath = null;
    });
  }

  Future<void> _createAccount() async {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final pin = _pinController.text.trim();
    if (name.isEmpty || username.isEmpty || pin.length != 4) return;

    final error = await AppScope.of(context).createChildAccount(
      name: name,
      username: username,
      pin: pin,
      avatarPath: _avatarPath,
    );

    if (!mounted) return;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    _resetForm();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.accountCreatedSuccess)),
    );
  }

  Future<void> _showEditParentAccountSheet(AppController controller) async {
    final l10n = context.l10n;
    final currentEmail = controller.parentEmail;

    final result = await showModalBottomSheet<EditParentAccountResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          MediaQuery.viewInsetsOf(sheetContext).bottom + 16,
        ),
        child: GlassCard(
          padding: EdgeInsets.zero,
          borderRadius: 24,
          child: EditParentAccountSheet(email: currentEmail),
        ),
      ),
    );

    if (result == null || !mounted) return;

    final error = await AppScope.of(context).updateParentAccount(
      email: result.email,
      password: result.password,
      currentPassword: result.currentPassword,
    );

    if (!mounted) return;
    if (error != null) {
      final message = switch (error) {
        'wrong_current_password' => l10n.currentPasswordIncorrect,
        'email_taken' => l10n.emailAlreadyTaken,
        'unauthenticated' || 'Unauthenticated.' => l10n.sessionExpired,
        'update_failed' => l10n.parentAccountUpdateFailed,
        _ => error,
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.parentAccountUpdatedSuccess)),
    );
  }

  Future<void> _showEditChildSheet(ChildAccount child) async {
    final l10n = context.l10n;

    final result = await showModalBottomSheet<EditChildResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          MediaQuery.viewInsetsOf(sheetContext).bottom + 16,
        ),
        child: GlassCard(
          padding: EdgeInsets.zero,
          borderRadius: 24,
          child: EditChildSheet(child: child),
        ),
      ),
    );

    if (result == null || !mounted) return;

    final error = await AppScope.of(context).updateChildAccount(
      childId: child.id,
      name: result.name,
      username: result.username,
      pin: result.pin,
      avatarPath: result.avatarPath,
      removeAvatar: result.removeAvatar,
    );

    if (!mounted) return;
    if (error != null) {
      final message = error == 'update_failed' ||
              error == 'forbidden' ||
              error == 'unauthenticated' ||
              error == 'Unauthenticated.'
          ? (error == 'unauthenticated' || error == 'Unauthenticated.'
              ? l10n.sessionExpired
              : l10n.childUpdateFailed)
          : error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.childUpdatedSuccess)),
    );
  }

  Future<void> _confirmDeleteChild(ChildAccount child) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteChildConfirmTitle),
        content: Text(l10n.deleteChildConfirmBody(child.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.taskDetailsCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
            child: Text(l10n.deleteChild),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final error = await AppScope.of(context).deleteChildAccount(child.id);

    if (!mounted) return;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.childDeletedSuccess)),
    );
  }

  Future<void> _logout() async {
    await AppScope.of(context).logout();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);

    return SizedBox.expand(
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return _buildBody(context, controller);
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, AppController controller) {
    final l10n = context.l10n;

    return FlatBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Align(
              alignment: AlignmentDirectional.centerEnd,
              child: LanguageToggle(),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.familyManagement,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            GlassCard(
              onTap: () => _showEditParentAccountSheet(controller),
              borderColor: AppColors.neonPurple.withValues(alpha: 0.35),
              child: Row(
                children: [
                  const Icon(
                    Icons.manage_accounts_rounded,
                    color: AppColors.neonPurple,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.editParentAccount,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (controller.parentEmail.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            controller.parentEmail,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.neonPurple,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GlassCard(
              onTap: () => setState(() => _showForm = !_showForm),
              borderColor: AppColors.neonPurple.withValues(alpha: 0.35),
              child: Row(
                children: [
                  const Icon(
                    Icons.person_add_rounded,
                    color: AppColors.neonPurple,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.createChildAccount,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    _showForm
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: AppColors.neonPurple,
                  ),
                ],
              ),
            ),
            if (_showForm) ...[
              const SizedBox(height: 12),
              GlassCard(
                child: Column(
                  children: [
                    Text(
                      l10n.childPhoto,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    ChildAvatarPicker(
                      name: _nameController.text,
                      avatarPath: _avatarPath,
                      onPick: _pickPhoto,
                      onRemove: _removePhoto,
                      pickLabel: l10n.pickPhoto,
                      changeLabel: l10n.changePhoto,
                      removeLabel: l10n.removePhoto,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(labelText: l10n.childNameLabel),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(labelText: l10n.usernameLabel),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pinController,
                      maxLength: 4,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      decoration: InputDecoration(labelText: l10n.pinLabel),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _createAccount,
                      child: Text(l10n.createAccount),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            Text(
              l10n.registeredChildren,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            ...controller.children.map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GlassCard(
                  child: ListTile(
                    leading: ChildAvatar(
                      name: child.name,
                      avatarPath: child.displayAvatar,
                      size: 44,
                      iconSize: 22,
                    ),
                    title: Text(child.name),
                    subtitle: Text('@${child.username}'),
                    trailing: PopupMenuButton<String>(
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        color: AppColors.neonPurple,
                      ),
                      onSelected: (value) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;
                          if (value == 'edit') {
                            _showEditChildSheet(child);
                          } else if (value == 'delete') {
                            _confirmDeleteChild(child);
                          }
                        });
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              const Icon(Icons.edit_rounded, size: 20),
                              const SizedBox(width: 8),
                              Text(l10n.editChild),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete_outline_rounded,
                                size: 20,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                l10n.deleteChild,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout_rounded),
              label: Text(l10n.logout),
            ),
          ],
        ),
      ),
    );
  }
}
