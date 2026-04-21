import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/word_entry.dart';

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
      path = p.join(dir.path, 'bai5_dictionary.db');
    } else {
      path = p.join(await getDatabasesPath(), 'bai5_dictionary.db');
    }
    return databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, v) async {
          await db.execute('''
            CREATE TABLE dictionary(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              word TEXT NOT NULL,
              meaning TEXT NOT NULL
            )
          ''');
          // seed from asset JSON
          final raw = await rootBundle.loadString('assets/dictionary.json');
          final list = jsonDecode(raw) as List<dynamic>;
          final batch = db.batch();
          for (final item in list) {
            final w = WordEntry.fromJson(item as Map<String, dynamic>);
            batch.insert('dictionary', {
              'word': w.word,
              'meaning': w.meaning,
            });
          }
          await batch.commit(noResult: true);
        },
      ),
    );
  }
}
