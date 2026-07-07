import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/screens/parent/parent_notifications_screen.dart';

class ParentTopBar extends StatelessWidget {
  const ParentTopBar({
    super.key,
    required this.unreadCount,
    this.onNotificationsTap,
  });

  final int unreadCount;
  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.l10n.appTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          IconButton(
            tooltip: context.l10n.notificationsTitle,
            onPressed: onNotificationsTap ??
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ParentNotificationsScreen(),
                    ),
                  );
                },
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text('$unreadCount'),
              child: const Icon(Icons.notifications_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
