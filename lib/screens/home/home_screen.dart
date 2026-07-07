import 'package:flutter/material.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/widgets/child/child_gift_store_section.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/home/home_daily_action_card.dart';
import 'package:gift_box/widgets/home/home_hero_card.dart';
import 'package:gift_box/widgets/home/home_reward_station.dart';
import 'package:gift_box/widgets/home/home_summary_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.childName,
    required this.isLampOn,
    required this.currentPoints,
    required this.completedTasks,
    required this.readyRewards,
    required this.onNavigateToPoints,
    this.onGiftBoxTap,
    this.giftPrizes = const [],
  });

  final String childName;
  final bool isLampOn;
  final int currentPoints;
  final int completedTasks;
  final int readyRewards;
  final VoidCallback onNavigateToPoints;
  final VoidCallback? onGiftBoxTap;
  final List<ChildGiftPrize> giftPrizes;

  @override
  Widget build(BuildContext context) {
    return FlatBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: HomeHeroCard(childName: childName),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: HomeRewardStation(
                  childName: childName,
                  isLampOn: isLampOn,
                  onGiftBoxTap: onGiftBoxTap,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeSummarySection(
                      points: currentPoints,
                      completedTasks: completedTasks,
                      readyRewards: readyRewards,
                      onViewAll: onNavigateToPoints,
                    ),
                    if (giftPrizes.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      ChildGiftStoreSection(prizes: giftPrizes),
                    ],
                    const SizedBox(height: 24),
                    HomeDailyActionCard(onExplore: onNavigateToPoints),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
