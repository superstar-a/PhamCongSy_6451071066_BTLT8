import '../models/word_entry.dart';
import '../utils/db_helper.dart';

class DictionaryController {
  Future<List<WordEntry>> search(String q) async {
    final db = await DBHelper.instance.database;
    final query = q.trim();
    final rows = query.isEmpty
        ? await db.query('dictionary', orderBy: 'word', limit: 100)
        : await db.query(
            'dictionary',
            where: 'word LIKE ? OR meaning LIKE ?',
            whereArgs: ['%$query%', '%$query%'],
            orderBy: 'word',
            limit: 100,
          );
    return rows.map((e) => WordEntry.fromMap(e)).toList();
  }

  Future<int> count() async {
    final db = await DBHelper.instance.database;
    final r = await db.rawQuery('SELECT COUNT(*) AS c FROM dictionary');
    return (r.first['c'] as int?) ?? 0;
  }
}
