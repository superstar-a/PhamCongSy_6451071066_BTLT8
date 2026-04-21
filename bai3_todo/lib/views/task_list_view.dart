import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';
import '../utils/constants.dart';
import '../widgets/mssv_banner.dart';

class TaskListView extends StatefulWidget {
  const TaskListView({super.key});
  @override
  State<TaskListView> createState() => _TaskListViewState();
}

class _TaskListViewState extends State<TaskListView> {
  final _ctrl = TaskController();
  final _input = TextEditingController();
  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final d = await _ctrl.getAll();
    setState(() => _tasks = d);
  }

  Future<void> _add() async {
    if (_input.text.trim().isEmpty) return;
    await _ctrl.insert(Task(title: _input.text.trim()));
    _input.clear();
    _load();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle), actions: [
        IconButton(
            icon: const Icon(Icons.upload_file),
            tooltip: 'Export JSON',
            onPressed: () async {
              final path = await _ctrl.exportJson();
              _snack('Da export: $path');
            }),
        IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Import JSON',
            onPressed: () async {
              final n = await _ctrl.importJson();
              _snack('Da import $n task');
              _load();
            }),
      ]),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _input,
                decoration: const InputDecoration(
                    labelText: 'Cong viec moi', border: OutlineInputBorder()),
                onSubmitted: (_) => _add(),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
                onPressed: _add,
                icon: const Icon(Icons.add),
                label: const Text('Them')),
          ]),
        ),
        Expanded(
          child: _tasks.isEmpty
              ? const Center(child: Text('Chua co task'))
              : ListView.builder(
                  itemCount: _tasks.length,
                  itemBuilder: (_, i) {
                    final t = _tasks[i];
                    return CheckboxListTile(
                      title: Text(t.title,
                          style: TextStyle(
                              decoration: t.isDone
                                  ? TextDecoration.lineThrough
                                  : null)),
                      value: t.isDone,
                      onChanged: (v) async {
                        await _ctrl.update(Task(
                            id: t.id, title: t.title, isDone: v ?? false));
                        _load();
                      },
                      secondary: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          await _ctrl.delete(t.id!);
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
