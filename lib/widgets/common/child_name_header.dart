import 'package:flutter/material.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';

class ChildNameHeader extends StatelessWidget {
  const ChildNameHeader({
    super.key,
    required this.childName,
    this.avatarPath,
  });

  final String childName;
  final String? avatarPath;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ChildAvatar(
            name: childName,
            avatarPath: avatarPath,
            size: 36,
            iconSize: 18,
          ),
          const SizedBox(width: 10),
          Text(
            childName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
