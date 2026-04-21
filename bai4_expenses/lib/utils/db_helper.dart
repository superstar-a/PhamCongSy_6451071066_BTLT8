import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DBHelper {
  DBHelper._();
  static final DBHelper instance = DBHelper._();
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    String path;
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final dir = await getApplicationDocumentsDirectory();
      path = p.join(dir.path, 'bai4_expenses.db');
    } else {
      path = p.join(await getDatabasesPath(), 'bai4_expenses.db');
    }
    return databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
        onCreate: (db, v) async {
          await db.execute('''
            CREATE TABLE categories(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL UNIQUE
            )
          ''');
          await db.execute('''
            CREATE TABLE expenses(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              amount REAL NOT NULL,
              note TEXT,
              categoryId INTEGER NOT NULL,
              FOREIGN KEY(categoryId) REFERENCES categories(id) ON DELETE CASCADE
            )
          ''');
          await db.insert('categories', {'name': 'An uong'});
          await db.insert('categories', {'name': 'Di lai'});
          await db.insert('categories', {'name': 'Mua sam'});
          await db.insert('categories', {'name': 'Khac'});
        },
      ),
    );
  }
}
