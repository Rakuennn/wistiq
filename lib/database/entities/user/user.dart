import 'package:hive_ce_flutter/adapters.dart';

class User with HiveObjectMixin {
  final String? name;
  final String? lastName;
  final int streak;

  User({
    this.name,
    this.lastName,
    required this.streak
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json['name'],
    lastName: json['lastName'],
    streak: json['streak']
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'lastName':lastName,
    'streak':streak
  };
  
  User copyWith({
    String? name,
    String? lastName,
    int? streak,
  }) {
    return User(
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
    );
  }
}
