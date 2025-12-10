import 'package:hive_ce_flutter/adapters.dart';

class CardHiveBox with HiveObjectMixin{
  final String font;
  final String back;
  final String hint;

  CardHiveBox({
    required this.font,
    required this.back,
    required this.hint,
  });

}