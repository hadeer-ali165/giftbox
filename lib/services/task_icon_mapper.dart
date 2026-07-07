import 'package:flutter/material.dart';

class TaskIconOption {
  const TaskIconOption({required this.key, required this.icon});

  final String key;
  final IconData icon;
}

/// All icons the parent can pick when creating a task.
const List<TaskIconOption> taskIconOptions = [
  TaskIconOption(key: 'star', icon: Icons.star_rounded),
  TaskIconOption(key: 'flag', icon: Icons.flag_rounded),
  TaskIconOption(key: 'bed', icon: Icons.bed_rounded),
  TaskIconOption(key: 'alarm', icon: Icons.alarm_rounded),
  TaskIconOption(key: 'moon', icon: Icons.nightlight_round),
  TaskIconOption(key: 'sun', icon: Icons.wb_sunny_rounded),
  TaskIconOption(key: 'book', icon: Icons.menu_book_rounded),
  TaskIconOption(key: 'school', icon: Icons.school_rounded),
  TaskIconOption(key: 'homework', icon: Icons.edit_note_rounded),
  TaskIconOption(key: 'calculate', icon: Icons.calculate_rounded),
  TaskIconOption(key: 'science', icon: Icons.science_rounded),
  TaskIconOption(key: 'brush', icon: Icons.brush_rounded),
  TaskIconOption(key: 'palette', icon: Icons.palette_rounded),
  TaskIconOption(key: 'music', icon: Icons.music_note_rounded),
  TaskIconOption(key: 'piano', icon: Icons.piano_rounded),
  TaskIconOption(key: 'restaurant', icon: Icons.restaurant_rounded),
  TaskIconOption(key: 'kitchen', icon: Icons.kitchen_rounded),
  TaskIconOption(key: 'cookie', icon: Icons.cookie_rounded),
  TaskIconOption(key: 'water', icon: Icons.water_drop_rounded),
  TaskIconOption(key: 'local_cafe', icon: Icons.local_cafe_rounded),
  TaskIconOption(key: 'shower', icon: Icons.shower_rounded),
  TaskIconOption(key: 'soap', icon: Icons.soap_rounded),
  TaskIconOption(key: 'clothes', icon: Icons.checkroom_rounded),
  TaskIconOption(key: 'laundry', icon: Icons.local_laundry_service_rounded),
  TaskIconOption(key: 'clean', icon: Icons.cleaning_services_rounded),
  TaskIconOption(key: 'trash', icon: Icons.delete_outline_rounded),
  TaskIconOption(key: 'recycle', icon: Icons.recycling_rounded),
  TaskIconOption(key: 'toys', icon: Icons.toys_rounded),
  TaskIconOption(key: 'sports', icon: Icons.sports_soccer_rounded),
  TaskIconOption(key: 'bike', icon: Icons.pedal_bike_rounded),
  TaskIconOption(key: 'walk', icon: Icons.directions_walk_rounded),
  TaskIconOption(key: 'fitness', icon: Icons.fitness_center_rounded),
  TaskIconOption(key: 'pets', icon: Icons.pets_rounded),
  TaskIconOption(key: 'plant', icon: Icons.eco_rounded),
  TaskIconOption(key: 'phone', icon: Icons.phonelink_erase_rounded),
  TaskIconOption(key: 'tv_off', icon: Icons.tv_off_rounded),
  TaskIconOption(key: 'game', icon: Icons.sports_esports_rounded),
  TaskIconOption(key: 'volume', icon: Icons.volume_down_rounded),
  TaskIconOption(key: 'heart', icon: Icons.favorite_rounded),
  TaskIconOption(key: 'smile', icon: Icons.sentiment_satisfied_alt_rounded),
  TaskIconOption(key: 'thumbs_up', icon: Icons.thumb_up_alt_rounded),
  TaskIconOption(key: 'handshake', icon: Icons.handshake_rounded),
  TaskIconOption(key: 'family', icon: Icons.family_restroom_rounded),
  TaskIconOption(key: 'gift', icon: Icons.card_giftcard_rounded),
  TaskIconOption(key: 'savings', icon: Icons.savings_rounded),
  TaskIconOption(key: 'check', icon: Icons.task_alt_rounded),
  TaskIconOption(key: 'lightbulb', icon: Icons.lightbulb_rounded),
];

String defaultTaskIconKey({required bool needsFocus}) {
  return needsFocus ? 'flag' : 'star';
}

IconData taskIconFromKey(String? key) {
  for (final option in taskIconOptions) {
    if (option.key == key) return option.icon;
  }

  switch (key) {
    case 'bed':
      return Icons.bed_rounded;
    case 'book':
      return Icons.menu_book_rounded;
    case 'restaurant':
      return Icons.restaurant_rounded;
    case 'water':
      return Icons.water_drop_rounded;
    case 'toys':
      return Icons.toys_rounded;
    case 'calculate':
      return Icons.calculate_rounded;
    case 'volume':
      return Icons.volume_down_rounded;
    case 'phone':
      return Icons.phonelink_erase_rounded;
    case 'alarm':
      return Icons.alarm_rounded;
    case 'flag':
      return Icons.flag_rounded;
    default:
      return Icons.star_rounded;
  }
}
