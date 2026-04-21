import 'package:flutter/material.dart';
import '../controllers/note_controller.dart';
import '../models/note.dart';
import '../utils/constants.dart';
import '../widgets/mssv_banner.dart';
import 'note_edit_view.dart';

class NoteListView extends StatefulWidget {
  const NoteListView({super.key});
  @override
  State<NoteListView> createState() => _NoteListViewState();
}

class _NoteListViewState extends State<NoteListView> {
  final _ctrl = NoteController();
  List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _ctrl.getAll();
    setState(() => _notes = data);
  }

  Future<void> _open([Note? n]) async {
    final ok = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NoteEditView(note: n)),
    );
    if (ok == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle)),
      body: Column(
        children: [
          const MssvBanner(),
          Expanded(
            child: _notes.isEmpty
                ? const Center(child: Text('Chua co ghi chu'))
                : ListView.separated(
                    itemCount: _notes.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final n = _notes[i];
                      return ListTile(
                        leading: const Icon(Icons.sticky_note_2_outlined),
                        title: Text(n.title),
                        subtitle: Text(
                          n.content,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await _ctrl.delete(n.id!);
                            _load();
                          },
                        ),
                        onTap: () => _open(n),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _open(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
