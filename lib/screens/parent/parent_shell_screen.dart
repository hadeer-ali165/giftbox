import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/screens/parent/parent_approvals_screen.dart';
import 'package:gift_box/screens/parent/parent_family_screen.dart';
import 'package:gift_box/screens/parent/parent_gift_store_screen.dart';
import 'package:gift_box/screens/parent/parent_home_screen.dart';
import 'package:gift_box/screens/parent/parent_tasks_screen.dart';
import 'package:gift_box/widgets/parent/add_task_menu_sheet.dart';
import 'package:gift_box/widgets/parent/parent_bottom_nav_bar.dart';
import 'package:gift_box/widgets/parent/parent_top_bar.dart';

class ParentShellScreen extends StatefulWidget {
  const ParentShellScreen({super.key});

  @override
  State<ParentShellScreen> createState() => _ParentShellScreenState();
}

class _ParentShellScreenState extends State<ParentShellScreen>
    with WidgetsBindingObserver {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshParentDashboard();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshParentDashboard();
    }
  }

  Future<void> _refreshParentDashboard() async {
    final controller = AppScope.of(context);
    await controller.refreshNotifications();
    await controller.refreshGiftStore();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Column(
            children: [
              ParentTopBar(unreadCount: controller.unreadNotificationCount),
              Expanded(
                child: IndexedStack(
                  index: _currentIndex,
                  children: const [
                    ParentHomeScreen(),
                    ParentGiftStoreScreen(),
                    ParentApprovalsScreen(),
                    ParentTasksScreen(),
                    ParentFamilyScreen(),
                  ],
                ),
              ),
            ],
          ),
          floatingActionButton: _currentIndex == 3
              ? FloatingActionButton(
                  onPressed: () => showAddTaskMenuSheet(context),
                  backgroundColor: AppColors.neonPurple,
                  child: const Icon(Icons.add_rounded),
                )
              : null,
          bottomNavigationBar: ParentBottomNavBar(
            currentIndex: _currentIndex,
            pendingCount: controller.pendingApprovals.length,
            onTap: (index) {
              setState(() => _currentIndex = index);
              if (index == 0 || index == 1 || index == 2) {
                _refreshParentDashboard();
              }
            },
          ),
        );
      },
    );
  }
}
