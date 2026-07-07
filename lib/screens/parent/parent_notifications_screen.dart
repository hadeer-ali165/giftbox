import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/app_notification.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class ParentNotificationsScreen extends StatelessWidget {
  const ParentNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = context.l10n;
    final notifications = controller.notifications;

    return FlatBackground(
      child: SafeArea(
        child: notifications.isEmpty
            ? Center(
                child: Text(
                  l10n.noNotifications,
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: notifications.length + 1,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Text(
                      l10n.notificationsTitle,
                      style: Theme.of(context).textTheme.headlineMedium,
                    );
                  }

                  final notification = notifications[index - 1];
                  final body = notification.type == 'target_reached' &&
                          notification.childName != null
                      ? l10n.targetReachedNotification(
                          notification.childName!,
                          controller.lampTargetPoints,
                        )
                      : notification.body;
                  return _NotificationCard(
                    notification: notification,
                    body: body,
                    onTap: () async {
                      if (!notification.isRead) {
                        await controller.markNotificationRead(notification.id);
                      }
                    },
                  );
                },
              ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.body,
    required this.onTap,
  });

  final AppNotification notification;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      borderColor: notification.isRead
          ? AppColors.glassBorder
          : AppColors.neonCyan.withValues(alpha: 0.35),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            notification.type == 'target_reached'
                ? Icons.emoji_events_rounded
                : Icons.notifications_rounded,
            color: notification.isRead
                ? AppColors.textMuted
                : AppColors.neonCyan,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: notification.isRead
                            ? FontWeight.w500
                            : FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void showTargetReachedAlert(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.surface,
        behavior: SnackBarBehavior.floating,
      ),
    );
}
