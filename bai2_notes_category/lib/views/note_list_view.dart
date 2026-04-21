import 'package:flutter/material.dart';
import '../controllers/category_controller.dart';
import '../controllers/note_controller.dart';
import '../models/category.dart';
import '../models/note.dart';
import '../utils/constants.dart';
import '../widgets/mssv_banner.dart';
import 'category_view.dart';
import 'note_edit_view.dart';

class NoteListView extends StatefulWidget {
  const NoteListView({super.key});
  @override
  State<NoteListView> createState() => _NoteListViewState();
}

class _NoteListViewState extends State<NoteListView> {
  final _noteCtrl = NoteController();
  final _catCtrl = CategoryController();
  List<Note> _notes = [];
  List<Category> _cats = [];
  int? _filterCat;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final c = await _catCtrl.getAll();
    final n = await _noteCtrl.getAll(categoryId: _filterCat);
    setState(() {
      _cats = c;
      _notes = n;
    });
  }

  Future<void> _open([Note? n]) async {
    final ok = await Navigator.push(context,
        MaterialPageRoute(builder: (_) => NoteEditView(note: n)));
    if (ok == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle), actions: [
        IconButton(
            icon: const Icon(Icons.folder_special),
            tooltip: 'Danh muc',
            onPressed: () async {
              await Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CategoryView()));
              _load();
            }),
      ]),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [
            const Text('Loc: '),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButton<int?>(
                isExpanded: true,
                value: _filterCat,
                hint: const Text('Tat ca'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tat ca')),
                  ..._cats.map((c) =>
                      DropdownMenuItem(value: c.id, child: Text(c.name))),
                ],
                onChanged: (v) {
                  setState(() => _filterCat = v);
                  _load();
                },
              ),
            ),
          ]),
        ),
        Expanded(
          child: _notes.isEmpty
              ? const Center(child: Text('Chua co ghi chu'))
              : ListView.separated(
                  itemCount: _notes.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final n = _notes[i];
                    return ListTile(
                      leading: const Icon(Icons.note),
                      title: Text(n.title),
                      subtitle: Text(
                          '[${n.categoryName ?? "?"}]  ${n.content}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      onTap: () => _open(n),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          await _noteCtrl.delete(n.id!);
                          _load();
                        },
                      ),
                    );
                  },
                ),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _open(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
