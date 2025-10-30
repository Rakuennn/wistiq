import 'package:flutter/material.dart';

@immutable
class User {
  final int? id;
  final String? name;
  final String? lastName;
  final int streak;

  const User({
    this.id,
    this.name,
    this.lastName,
    required this.streak
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    name: json['name'],
    lastName: json['lastName'],
    streak: json['streak']
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'lastName':lastName,
    'streak':streak
  };
  
  User copyWith({
    int? id,
    String? name,
    String? lastName,
    int? streak,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      streak: streak ?? this.streak,
    );
  }
}
