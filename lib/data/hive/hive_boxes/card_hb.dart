import 'package:hive_ce_flutter/adapters.dart';

class CardHiveBox with HiveObjectMixin{
  final String front;
  final String back;
  final String hint;

  CardHiveBox({
    required this.front,
    required this.back,
    required this.hint,
  });

}