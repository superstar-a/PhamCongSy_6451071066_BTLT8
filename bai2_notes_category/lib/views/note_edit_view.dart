import 'package:flutter/material.dart';
import '../controllers/category_controller.dart';
import '../controllers/note_controller.dart';
import '../models/category.dart';
import '../models/note.dart';
import '../widgets/mssv_banner.dart';

class NoteEditView extends StatefulWidget {
  final Note? note;
  const NoteEditView({super.key, this.note});

  @override
  State<NoteEditView> createState() => _NoteEditViewState();
}

class _NoteEditViewState extends State<NoteEditView> {
  final _title = TextEditingController();
  final _content = TextEditingController();
  final _noteCtrl = NoteController();
  final _catCtrl = CategoryController();
  List<Category> _cats = [];
  int? _catId;

  @override
  void initState() {
    super.initState();
    _load();
    if (widget.note != null) {
      _title.text = widget.note!.title;
      _content.text = widget.note!.content;
      _catId = widget.note!.categoryId;
    }
  }

  Future<void> _load() async {
    final d = await _catCtrl.getAll();
    setState(() {
      _cats = d;
      _catId ??= d.isNotEmpty ? d.first.id : null;
    });
  }

  Future<void> _save() async {
    if (_title.text.trim().isEmpty || _catId == null) return;
    final n = Note(
      id: widget.note?.id,
      title: _title.text.trim(),
      content: _content.text.trim(),
      categoryId: _catId!,
    );
    if (n.id == null) {
      await _noteCtrl.insert(n);
    } else {
      await _noteCtrl.update(n);
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.note != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Sua ghi chu' : 'Them ghi chu'), actions: [
        if (editing)
          IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await _noteCtrl.delete(widget.note!.id!);
                if (mounted) Navigator.pop(context, true);
              }),
      ]),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            TextField(
                controller: _title,
                decoration: const InputDecoration(
                    labelText: 'Tieu de', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: _catId,
              decoration: const InputDecoration(
                  labelText: 'Danh muc', border: OutlineInputBorder()),
              items: _cats
                  .map((c) =>
                      DropdownMenuItem(value: c.id, child: Text(c.name)))
                  .toList(),
              onChanged: (v) => setState(() => _catId = v),
            ),
            const SizedBox(height: 12),
            TextField(
                controller: _content,
                maxLines: 6,
                decoration: const InputDecoration(
                    labelText: 'Noi dung', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save),
                  label: const Text('Luu')),
            ),
          ]),
        ),
      ]),
    );
  }
}
