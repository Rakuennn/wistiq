import 'package:hive_ce_flutter/adapters.dart';

class UserHiveModel with HiveObjectMixin {
  final String name;
  final String? lastName;
  final int streak;

  UserHiveModel({
    required this.name,
    this.lastName,
    required this.streak
  });

  factory UserHiveModel.fromJson(Map<String, dynamic> json) => UserHiveModel(
    name: json['name'],
    lastName: json['lastName'],
    streak: json['streak']
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'lastName':lastName,
    'streak':streak
  };
  
  UserHiveModel copyWith({
    String? name,
    String? lastName,
    int? streak,
  }) {
    return UserHiveModel(
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
    );
  }
}
