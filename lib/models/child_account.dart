class ChildAccount {
  const ChildAccount({
    required this.id,
    required this.name,
    required this.username,
    this.pin,
    this.avatarPath,
    this.avatarUrl,
  });

  final int id;
  final String name;
  final String username;
  final String? pin;
  final String? avatarPath;
  final String? avatarUrl;

  String? get displayAvatar => avatarPath ?? avatarUrl;

  ChildAccount copyWith({
    int? id,
    String? name,
    String? username,
    String? pin,
    String? avatarPath,
    String? avatarUrl,
    bool clearAvatar = false,
  }) {
    return ChildAccount(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      pin: pin ?? this.pin,
      avatarPath: clearAvatar ? null : (avatarPath ?? this.avatarPath),
      avatarUrl: clearAvatar ? null : (avatarUrl ?? this.avatarUrl),
    );
  }
}
