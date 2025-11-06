class UserModel {
  final int id;
  final String name;
  final String? lastName;
  final int streak;

  UserModel({
    required this.id,
    required this.name,
    required this.lastName,
    required this.streak,
  });
}
