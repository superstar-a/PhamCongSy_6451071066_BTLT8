import 'package:flutter/material.dart';
import '../controllers/note_controller.dart';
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
  final _ctrl = NoteController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _title.text = widget.note!.title;
      _content.text = widget.note!.content;
    }
  }

  Future<void> _save() async {
    if (_title.text.trim().isEmpty) return;
    final n = Note(
      id: widget.note?.id,
      title: _title.text.trim(),
      content: _content.text.trim(),
    );
    if (n.id == null) {
      await _ctrl.insert(n);
    } else {
      await _ctrl.update(n);
    }
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _delete() async {
    if (widget.note?.id != null) {
      await _ctrl.delete(widget.note!.id!);
      if (mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.note != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'Sua ghi chu' : 'Them ghi chu'),
        actions: [
          if (editing)
            IconButton(icon: const Icon(Icons.delete), onPressed: _delete),
        ],
      ),
      body: Column(
        children: [
          const MssvBanner(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _title,
                  decoration: const InputDecoration(
                      labelText: 'Tieu de', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _content,
                  maxLines: 6,
                  decoration: const InputDecoration(
                      labelText: 'Noi dung', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save),
                    label: const Text('Luu'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
