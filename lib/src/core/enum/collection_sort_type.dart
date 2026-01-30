import 'package:wistiq_project/src/data/service/sqflite/table/collection_table.dart';

enum CollectionSortType {
  createdAt(CollectionTable.createdAt),
  updatedAt(CollectionTable.updatedAt),
  collectionName(CollectionTable.collectionName);
  
  final String columnName;
  const CollectionSortType(this.columnName);
}