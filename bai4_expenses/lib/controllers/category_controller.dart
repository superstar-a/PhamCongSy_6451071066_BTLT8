import '../models/category.dart';
import '../utils/db_helper.dart';

class CategoryController {
  Future<List<Category>> getAll() async {
    final db = await DBHelper.instance.database;
    final rows = await db.query('categories', orderBy: 'name');
    return rows.map((e) => Category.fromMap(e)).toList();
  }

  Future<int> insert(Category c) async {
    final db = await DBHelper.instance.database;
    return db.insert('categories', c.toMap());
  }
}
