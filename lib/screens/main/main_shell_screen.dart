import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/screens/home/home_screen.dart';
import 'package:gift_box/screens/lamp/lamp_screen.dart';
import 'package:gift_box/screens/points/points_screen.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/widgets/points/task_details_dialog.dart';
import 'package:gift_box/widgets/common/child_name_header.dart';
import 'package:gift_box/widgets/common/language_toggle.dart';
import 'package:gift_box/screens/child/child_gift_store_screen.dart';
import 'package:gift_box/widgets/child/gift_number_picker_dialog.dart';
import 'package:gift_box/widgets/child/task_group_quiz_sheet.dart';
import 'package:gift_box/widgets/navigation/app_bottom_nav_bar.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen>
    with WidgetsBindingObserver {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      AppScope.of(context).refreshChildSession();
    }
  }

  Future<void> _completeTask(String taskId) async {
    final controller = AppScope.of(context);
    final task = controller.tasks.firstWhere((t) => t.id == taskId);
    if (task.status != TaskStatus.active) return;

    final details = await showTaskDetailsDialog(context, task: task);
    if (details == null || !mounted) return;

    final error = await controller.submitTaskForApproval(
      taskId,
      childDetails: details,
    );

    if (!mounted) return;
    if (error != null) {
      final message = error == 'submit_failed' || error == 'forbidden'
          ? context.l10n.taskSubmitFailed
          : error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l10n.taskSentForApproval(task.title)),
          backgroundColor: AppColors.surface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  void _turnOffLamp({required String message}) {
    final controller = AppScope.of(context);
    if (!controller.isLampOn) return;

    controller.turnOffLampIfOn();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.surface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  Future<void> _onGiftBoxTap() async {
    final controller = AppScope.of(context);
    final l10n = context.l10n;

    if (!controller.isLampOn) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.lampMustBeOnForGift)),
      );
      return;
    }

    await controller.refreshActiveTaskGroup();
    if (!mounted) return;

    if (controller.hasGiftPickAvailable) {
      await controller.turnOffLampIfOn();
      if (!mounted) return;
      await _pickGiftNumber();
      return;
    }

    if (controller.hasQuizAvailable) {
      final group = controller.activeTaskGroup;
      if (group == null || group.questions.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quizNotReady)),
        );
        return;
      }

      await controller.turnOffLampIfOn();
      if (!mounted) return;

      final passed = await showTaskGroupQuizSheet(context, group: group);
      if (!mounted || passed != true) return;

      await controller.refreshActiveTaskGroup();
      if (!mounted) return;

      if (!controller.hasGiftPickAvailable) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quizNotReady)),
        );
        return;
      }

      await _pickGiftNumber();
      return;
    }

    final group = controller.activeTaskGroup;
    if (group != null && group.questions.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.completeTasksForGift)),
      );
      return;
    }

    if (controller.hasGroupedTasks) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.quizNotReady)),
      );
      return;
    }

    await controller.turnOffLampIfOn(resetCycle: true);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.giftEnjoyMessage),
          backgroundColor: AppColors.surface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  Future<void> _pickGiftNumber() async {
    final controller = AppScope.of(context);
    final l10n = context.l10n;

    if (!controller.hasGiftPickAvailable) {
      await controller.refreshActiveTaskGroup();
    }

    final group = controller.activeTaskGroup;
    if (group == null || group.giftSlots.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.giftPickFailed)),
      );
      return;
    }

    final slotNumber = await showGiftNumberPickerDialog(
      context,
      slots: group.giftSlots,
    );
    if (slotNumber == null || !mounted) return;

    final prize = await controller.pickTaskGroupGift(slotNumber);
    if (!mounted) return;
    if (prize == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.giftPickFailed)),
      );
      return;
    }

    await showGiftRevealDialog(
      context,
      slotNumber: prize.slotNumber,
      giftTitle: prize.giftTitle,
      giftDescription: prize.giftDescription,
      giftImageUrl: prize.giftImageUrl,
    );

    if (!mounted) return;
    await controller.refreshGiftStore();
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.giftAddedToStore),
        action: SnackBarAction(
          label: l10n.navStore,
          onPressed: () => setState(() => _currentIndex = 2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: false,
        title: ChildNameHeader(
          childName: controller.activeChildName,
          avatarPath: controller.activeChildAvatarPath,
        ),
        actions: [
          const Padding(
            padding: EdgeInsetsDirectional.only(end: 4),
            child: LanguageToggle(compact: true),
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: controller.logout,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return IndexedStack(
            index: _currentIndex,
            children: [
              HomeScreen(
                childName: controller.activeChildName,
                isLampOn: controller.isLampOn,
                currentPoints: controller.currentPoints,
                completedTasks: controller.completedTasksCount,
                readyRewards: controller.readyRewards,
                onNavigateToPoints: () => setState(() => _currentIndex = 1),
                onGiftBoxTap: _onGiftBoxTap,
                giftPrizes: controller.giftPrizes,
              ),
              PointsScreen(
                childName: controller.activeChildName,
                avatarPath: controller.activeChildAvatarPath,
                currentPoints: controller.currentPoints,
                isLampOn: controller.isLampOn,
                tasks: controller.tasks,
                onCompleteTask: _completeTask,
                onTurnOffLamp: () =>
                    _turnOffLamp(message: context.l10n.lampTurnedOff),
              ),
              const ChildGiftStoreScreen(),
              LampScreen(
                onTurnOffLamp: () =>
                    _turnOffLamp(message: context.l10n.lampTurnedOff),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
