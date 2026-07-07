import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/screens/parent/parent_notifications_screen.dart';
import 'package:gift_box/services/api_exception.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class ParentApprovalsScreen extends StatelessWidget {
  const ParentApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = context.l10n;
    final approvals = controller.pendingApprovals;

    return FlatBackground(
      child: SafeArea(
        child: approvals.isEmpty
            ? Center(
                child: Text(
                  l10n.noApprovals,
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: approvals.length + 1,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.approvalsTitle,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.reviewAchievements(controller.activeChildName),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textMuted,
                              ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );
                  }

                  final approval = approvals[index - 1];
                  return GlassCard(
                    borderColor: AppColors.neonPurple.withValues(alpha: 0.25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          approval.taskTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.pointsPlus(approval.points),
                          style: const TextStyle(
                            color: AppColors.neonCyan,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.background.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.glassBorder),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.childTaskDetailsLabel,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      color: AppColors.neonPink,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                approval.childDetails,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(height: 1.45),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    controller.rejectRequest(approval.id),
                                icon: const Icon(Icons.close_rounded, size: 18),
                                label: Text(l10n.reject),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFFFF6B6B),
                                  side: BorderSide(
                                    color: const Color(0xFFFF6B6B)
                                        .withValues(alpha: 0.5),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  try {
                                    final targetReached = await controller
                                        .approveRequest(approval.id);
                                    if (!context.mounted) return;
                                    if (targetReached) {
                                      showTargetReachedAlert(
                                        context,
                                        l10n.targetReachedNotification(
                                          controller.activeChildName,
                                          controller.lampTargetPoints,
                                        ),
                                      );
                                    }
                                  } on ApiException catch (e) {
                                    if (!context.mounted) return;
                                    if (e.message.contains('already processed')) {
                                      await controller.refreshApprovals();
                                    }
                                    final message = _approvalErrorMessage(
                                      l10n,
                                      e,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(message)),
                                    );
                                  } catch (_) {
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(l10n.loginNetworkError),
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.check_rounded, size: 18),
                                label: Text(l10n.approve),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.success,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

String _approvalErrorMessage(dynamic l10n, ApiException error) {
  if (error.message.contains('already processed')) {
    return l10n.approvalAlreadyProcessed;
  }
  if (error.message == 'network_error') {
    return l10n.loginNetworkError;
  }
  if (error.message == 'server_error' ||
      (error.statusCode != null && error.statusCode! >= 500)) {
    return l10n.approvalServerError;
  }
  if (error.message == 'unauthenticated' ||
      error.message == 'Unauthenticated.') {
    return l10n.sessionExpired;
  }
  return error.message.isNotEmpty ? error.message : l10n.approvalFailed;
}
