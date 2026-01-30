import 'package:wistiq_project/src/data/service/sqflite/table/card_table.dart';

enum CardSortType {
  cardFront(CardTable.front),
  cardBack(CardTable.back),
  createdAt(CardTable.createdAt),
  updatedAt(CardTable.updatedAt);

  final String columnName;
  const CardSortType(this.columnName);
}