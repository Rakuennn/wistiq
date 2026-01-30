import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';

class SqfliteService {
  static const String _databaseName = 'wistiq.db';
  static const int _databaseVersion = 1;

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onConfigure: _onConfigure,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> debugPrintAllTables() async {
    if (kDebugMode) {
      final db = await database;

      final tables = await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");

      print('=== Tables: $tables ===');

      for (var table in tables) {
        final tableName = table['name'] as String;
        if (tableName.startsWith('sqlite_') || tableName.startsWith('android_')) continue;

        final data = await db.query(tableName);
        print('=== $tableName (${data.length} rows) ===');
        for (var row in data) {
          print(row);
        }
      }
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${CollectionTable.tableName} (
        ${CollectionTable.id} TEXT PRIMARY KEY,
        ${CollectionTable.ownerId} TEXT,
        ${CollectionTable.collectionName} TEXT,
        ${CollectionTable.visibilityLevel} INTEGER,
        ${CollectionTable.isFavorite} INTEGER,
        ${CollectionTable.createdAt} TEXT,
        ${CollectionTable.updatedAt} TEXT,
        ${CollectionTable.isDeleted} INTEGER
      )
    ''');

    await db.execute(''' 
      CREATE TABLE ${CollectionItemTable.tableName}(
        ${CollectionItemTable.collectionId} TEXT,
        ${CollectionItemTable.deckId} TEXT,
        ${CollectionItemTable.progress} INTEGER,
        ${CollectionItemTable.lastReviewAt} TEXT,
        ${CollectionItemTable.createdAt} TEXT,
        ${CollectionItemTable.updatedAt} TEXT,
        ${CollectionItemTable.isDeleted} INTEGER,
        PRIMARY KEY (${CollectionItemTable.collectionId}, ${CollectionItemTable.deckId}),
        FOREIGN KEY (${CollectionItemTable.collectionId}) REFERENCES ${CollectionTable.tableName}(${CollectionTable.id}) ON DELETE CASCADE,
        FOREIGN KEY (${CollectionItemTable.deckId}) REFERENCES ${DeckTable.tableName}(${DeckTable.id}) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${DeckTable.tableName} (
        ${DeckTable.id} TEXT PRIMARY KEY,
        ${DeckTable.ownerId} TEXT,
        ${DeckTable.deckName} TEXT,
        ${DeckTable.isFavorite} INTEGER,
        ${DeckTable.visibilityLevel} INTEGER,
        ${DeckTable.createdAt} TEXT,
        ${DeckTable.updatedAt} TEXT,
        ${DeckTable.isDeleted} INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE ${DeckCardPreferencesTable.tableName} (
        ${DeckCardPreferencesTable.deckId} TEXT,
        ${DeckCardPreferencesTable.cardId} TEXT,
        ${DeckCardPreferencesTable.lastReviewAt} TEXT,
        ${DeckCardPreferencesTable.createdAt} TEXT,
        ${DeckCardPreferencesTable.updatedAt} TEXT,
        ${DeckCardPreferencesTable.isDeleted} INTEGER,
        PRIMARY KEY (${DeckCardPreferencesTable.deckId}, ${DeckCardPreferencesTable.cardId}),
        FOREIGN KEY (${DeckCardPreferencesTable.deckId}) REFERENCES ${DeckTable.tableName}(${DeckTable.id}) ON DELETE CASCADE,
        FOREIGN KEY (${DeckCardPreferencesTable.cardId}) REFERENCES ${CardTable.tableName}(${CardTable.id}) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE ${CardTable.tableName} (
        ${CardTable.id} TEXT PRIMARY KEY,
        ${CardTable.front} TEXT,
        ${CardTable.back} TEXT,
        ${CardTable.hint} TEXT,
        ${CardTable.status} INTEGER,
        ${CardTable.isFavorite} INTEGER,
        ${CardTable.createdAt} TEXT,
        ${CardTable.updatedAt} TEXT,
        ${CardTable.isDeleted} INTEGER
      )
    ''');
  }

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}

final sqfliteServiceProvider = Provider<SqfliteService>((ref) {
  return SqfliteService();
});
