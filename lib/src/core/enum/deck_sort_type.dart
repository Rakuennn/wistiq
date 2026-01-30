import 'package:wistiq_project/src/data/service/sqflite/table/deck_table.dart';

enum DeckSortType {
  createdAt(DeckTable.createdAt),
  updatedAt(DeckTable.updatedAt),
  deckName(DeckTable.deckName);
  
  final String columnName;
  const DeckSortType(this.columnName);
}