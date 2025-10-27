import 'package:flutter/material.dart';

@immutable
class User {
  final String id;
  final String name;
  final String lastName;
  final int streak;

  const User({
    required this.id,
    required this.name,
    required this.lastName,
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
}
