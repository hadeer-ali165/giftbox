import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/models/child_account.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';
import 'package:image_picker/image_picker.dart';

class EditChildResult {
  const EditChildResult({
    required this.name,
    required this.username,
    this.pin,
    this.avatarPath,
    this.removeAvatar = false,
  });

  final String name;
  final String username;
  final String? pin;
  final String? avatarPath;
  final bool removeAvatar;
}

class EditChildSheet extends StatefulWidget {
  const EditChildSheet({super.key, required this.child});

  final ChildAccount child;

  @override
  State<EditChildSheet> createState() => _EditChildSheetState();
}

class _EditChildSheetState extends State<EditChildSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _pinController;
  final _imagePicker = ImagePicker();

  String? _avatarPath;
  var _removeAvatar = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.child.name);
    _usernameController = TextEditingController(text: widget.child.username);
    _pinController = TextEditingController();
    _avatarPath = widget.child.avatarPath;
  }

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
      setState(() {
        _avatarPath = image.path;
        _removeAvatar = false;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pluginRestartRequired)),
      );
    }
  }

  void _removePhoto() {
    setState(() {
      _avatarPath = null;
      _removeAvatar = true;
    });
  }

  void _save() {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final pin = _pinController.text.trim();

    if (name.isEmpty || username.isEmpty) return;
    if (pin.isNotEmpty && pin.length != 4) return;

    Navigator.of(context).pop(
      EditChildResult(
        name: name,
        username: username,
        pin: pin.isEmpty ? null : pin,
        avatarPath: _avatarPath,
        removeAvatar: _removeAvatar,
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
            l10n.editChild,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ChildAvatarPicker(
            name: _nameController.text,
            avatarPath: _removeAvatar
                ? null
                : (_avatarPath ?? widget.child.displayAvatar),
            onPick: _pickPhoto,
            onRemove: _removePhoto,
            pickLabel: l10n.pickPhoto,
            changeLabel: l10n.changePhoto,
            removeLabel: l10n.removePhoto,
          ),
          const SizedBox(height: 12),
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
            decoration: InputDecoration(
              labelText: l10n.pinLabel,
              hintText: l10n.pinOptionalHint,
            ),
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
