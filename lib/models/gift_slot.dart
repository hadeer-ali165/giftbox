class GiftSlot {
  const GiftSlot({
    required this.id,
    required this.slotNumber,
    this.giftTitle,
    this.giftDescription,
    this.giftImageUrl,
  });

  final String id;
  final int slotNumber;
  final String? giftTitle;
  final String? giftDescription;
  final String? giftImageUrl;
}
