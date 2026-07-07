class ChildGiftPrize {
  const ChildGiftPrize({
    required this.id,
    required this.taskGroupId,
    this.taskGroupTitle,
    required this.childId,
    this.childName,
    required this.slotNumber,
    this.giftTitle,
    this.giftDescription,
    this.giftImageUrl,
    this.selectedAt,
  });

  final String id;
  final String taskGroupId;
  final String? taskGroupTitle;
  final String childId;
  final String? childName;
  final int slotNumber;
  final String? giftTitle;
  final String? giftDescription;
  final String? giftImageUrl;
  final DateTime? selectedAt;

  String get displayTitle => giftTitle ?? '';
}
