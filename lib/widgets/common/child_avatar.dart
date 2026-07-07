import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gift_box/core/theme/app_colors.dart';

class ChildAvatar extends StatelessWidget {
  const ChildAvatar({
    super.key,
    required this.name,
    this.avatarPath,
    this.size = 48,
    this.iconSize,
    this.borderColor,
  });

  final String name;
  final String? avatarPath;
  final double size;
  final double? iconSize;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    final resolvedBorder = borderColor ?? AppColors.neonPink.withValues(alpha: 0.4);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.neonPink.withValues(alpha: 0.12),
        border: Border.all(color: resolvedBorder, width: 2),
        image: _avatarImage(),
      ),
      alignment: Alignment.center,
      child: _avatarImage() == null
          ? (avatarPath == null
              ? Icon(
                  Icons.favorite_rounded,
                  color: AppColors.neonPink,
                  size: iconSize ?? size * 0.45,
                )
              : Text(
                  initial,
                  style: TextStyle(
                    fontSize: size * 0.38,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ))
          : null,
    );
  }

  DecorationImage? _avatarImage() {
    final path = avatarPath;
    if (path == null || path.isEmpty) return null;

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return DecorationImage(
        image: NetworkImage(path),
        fit: BoxFit.cover,
      );
    }

    final file = File(path);
    if (!file.existsSync()) return null;
    return DecorationImage(
      image: FileImage(file),
      fit: BoxFit.cover,
    );
  }
}

class ChildAvatarPicker extends StatelessWidget {
  const ChildAvatarPicker({
    super.key,
    required this.name,
    this.avatarPath,
    required this.onPick,
    this.onRemove,
    this.pickLabel,
    this.changeLabel,
    this.removeLabel,
  });

  final String name;
  final String? avatarPath;
  final VoidCallback onPick;
  final VoidCallback? onRemove;
  final String? pickLabel;
  final String? changeLabel;
  final String? removeLabel;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = avatarPath != null && avatarPath!.isNotEmpty;

    return Column(
      children: [
        GestureDetector(
          onTap: onPick,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              ChildAvatar(
                name: name.isNotEmpty ? name : '?',
                avatarPath: avatarPath,
                size: 88,
                borderColor: AppColors.neonPurple.withValues(alpha: 0.5),
              ),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.neonPurple,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  size: 14,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.photo_library_rounded, size: 18),
          label: Text(hasPhoto ? (changeLabel ?? 'Change photo') : (pickLabel ?? 'Choose photo')),
        ),
        if (hasPhoto && onRemove != null)
          TextButton(
            onPressed: onRemove,
            child: Text(
              removeLabel ?? 'Remove photo',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
          ),
      ],
    );
  }
}
