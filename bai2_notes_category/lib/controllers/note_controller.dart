import '../models/note.dart';
import '../utils/db_helper.dart';

class NoteController {
  Future<List<Note>> getAll({int? categoryId}) async {
    final db = await DBHelper.instance.database;
    final where = categoryId == null ? '' : 'WHERE n.categoryId = ?';
    final args = categoryId == null ? <Object?>[] : [categoryId];
    final rows = await db.rawQuery('''
      SELECT n.*, c.name AS categoryName
      FROM notes n JOIN categories c ON n.categoryId = c.id
      $where
      ORDER BY n.id DESC
    ''', args);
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
