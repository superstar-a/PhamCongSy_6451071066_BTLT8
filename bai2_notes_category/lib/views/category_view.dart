import 'package:flutter/material.dart';
import '../controllers/category_controller.dart';
import '../models/category.dart';
import '../widgets/mssv_banner.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});
  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  final _ctrl = CategoryController();
  final _name = TextEditingController();
  List<Category> _cats = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final d = await _ctrl.getAll();
    setState(() => _cats = d);
  }

  Future<void> _add() async {
    if (_name.text.trim().isEmpty) return;
    try {
      await _ctrl.insert(Category(name: _name.text.trim()));
      _name.clear();
      _load();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Danh muc da ton tai')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quan ly danh muc')),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _name,
                decoration: const InputDecoration(
                    labelText: 'Ten danh muc', border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _add, child: const Text('Them')),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _cats.length,
            itemBuilder: (_, i) {
              final c = _cats[i];
              return ListTile(
                leading: const Icon(Icons.folder),
                title: Text(c.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await _ctrl.delete(c.id!);
                    _load();
                  },
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
