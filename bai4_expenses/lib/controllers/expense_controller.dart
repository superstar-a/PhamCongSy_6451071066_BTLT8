import '../models/expense.dart';
import '../utils/db_helper.dart';

class ExpenseController {
  Future<List<Expense>> getAll() async {
    final db = await DBHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT e.*, c.name AS categoryName
      FROM expenses e JOIN categories c ON e.categoryId = c.id
      ORDER BY e.id DESC
    ''');
    return rows.map((e) => Expense.fromMap(e)).toList();
  }

  Future<Map<String, double>> sumByCategory() async {
    final db = await DBHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT c.name AS name, COALESCE(SUM(e.amount),0) AS total
      FROM categories c LEFT JOIN expenses e ON e.categoryId = c.id
      GROUP BY c.id ORDER BY c.name
    ''');
    return {for (final r in rows) r['name'] as String: (r['total'] as num).toDouble()};
  }

  Future<double> total() async {
    final db = await DBHelper.instance.database;
    final r = await db.rawQuery('SELECT COALESCE(SUM(amount),0) AS t FROM expenses');
    return (r.first['t'] as num).toDouble();
  }

  Future<int> insert(Expense e) async {
    final db = await DBHelper.instance.database;
    return db.insert('expenses', e.toMap());
  }

  Future<int> update(Expense e) async {
    final db = await DBHelper.instance.database;
    return db.update('expenses', e.toMap(), where: 'id=?', whereArgs: [e.id]);
  }

  Future<int> delete(int id) async {
    final db = await DBHelper.instance.database;
    return db.delete('expenses', where: 'id=?', whereArgs: [id]);
  }
}
