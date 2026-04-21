import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';
import '../utils/db_helper.dart';

class TaskController {
  Future<List<Task>> getAll() async {
    final db = await DBHelper.instance.database;
    final rows = await db.query('tasks', orderBy: 'id DESC');
    return rows.map((e) => Task.fromMap(e)).toList();
  }

  Future<int> insert(Task t) async {
    final db = await DBHelper.instance.database;
    return db.insert('tasks', t.toMap());
  }

  Future<int> update(Task t) async {
    final db = await DBHelper.instance.database;
    return db.update('tasks', t.toMap(), where: 'id=?', whereArgs: [t.id]);
  }

  Future<int> delete(int id) async {
    final db = await DBHelper.instance.database;
    return db.delete('tasks', where: 'id=?', whereArgs: [id]);
  }

  Future<File> _backupFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File(p.join(dir.path, 'tasks_backup.json'));
  }

  Future<String> exportJson() async {
    final data = await getAll();
    final file = await _backupFile();
    final json = jsonEncode(data.map((t) => t.toJson()).toList());
    await file.writeAsString(json);
    return file.path;
  }

  Future<int> importJson() async {
    final file = await _backupFile();
    if (!await file.exists()) return 0;
    final txt = await file.readAsString();
    final list = jsonDecode(txt) as List<dynamic>;
    final db = await DBHelper.instance.database;
    await db.delete('tasks');
    int n = 0;
    for (final item in list) {
      final t = Task.fromJson(item as Map<String, dynamic>);
      await db.insert('tasks', {
        'title': t.title,
        'isDone': t.isDone ? 1 : 0,
      });
      n++;
    }
    return n;
  }
}
