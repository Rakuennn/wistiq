import 'package:flutter/material.dart';

@immutable
class TagEntity {
  final int id;
  final String tagName;

  const TagEntity({required this.id, required this.tagName});
}
