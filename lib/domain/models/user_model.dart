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

    UserModel copyWith({
    String? name,
    String? lastName,
    int? streak,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
    );
  }
}
