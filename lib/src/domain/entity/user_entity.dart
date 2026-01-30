class UserEntity {
  final String id;
  final String name;
  final String? lastName;
  final int streak;
  final String profileImagePath;

  UserEntity({
    required this.id,
    required this.name,
    this.lastName,
    required this.streak,
    required this.profileImagePath,
  });
}
