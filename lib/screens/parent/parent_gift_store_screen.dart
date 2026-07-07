import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/parent/parent_child_selector.dart';
import 'package:gift_box/widgets/parent/parent_gift_store_section.dart';

class ParentGiftStoreScreen extends StatefulWidget {
  const ParentGiftStoreScreen({super.key});

  @override
  State<ParentGiftStoreScreen> createState() => _ParentGiftStoreScreenState();
}

class _ParentGiftStoreScreenState extends State<ParentGiftStoreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppScope.of(context).refreshGiftStore();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);

    return FlatBackground(
      child: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            return RefreshIndicator(
              onRefresh: controller.refreshGiftStore,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    context.l10n.giftStoreTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  if (controller.children.length > 1) ...[
                    const SizedBox(height: 16),
                    ParentChildSelector(
                      children: controller.children,
                      activeChildId: controller.activeChild?.id,
                      onSelected: (id) async {
                        final error =
                            await AppScope.of(context).selectActiveChild(id);
                        if (!mounted || error == null) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(error)),
                        );
                      },
                    ),
                  ],
                  const SizedBox(height: 20),
                  ParentGiftStoreSection(
                    prizes: controller.giftPrizes,
                    showTitle: false,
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
