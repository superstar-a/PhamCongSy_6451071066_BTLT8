import '../models/note.dart';
import '../utils/db_helper.dart';

class NoteController {
  Future<List<Note>> getAll() async {
    final db = await DBHelper.instance.database;
    final rows = await db.query('notes', orderBy: 'id DESC');
    return rows.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> insert(Note n) async {
    final db = await DBHelper.instance.database;
    return db.insert('notes', n.toMap());
  }

  Future<int> update(Note n) async {
    final db = await DBHelper.instance.database;
    return db.update('notes', n.toMap(), where: 'id=?', whereArgs: [n.id]);
  }

  Future<int> delete(int id) async {
    final db = await DBHelper.instance.database;
    return db.delete('notes', where: 'id=?', whereArgs: [id]);
  }
}
