import 'package:flutter/material.dart';
import '../controllers/dictionary_controller.dart';
import '../models/word_entry.dart';
import '../utils/constants.dart';
import '../widgets/mssv_banner.dart';

class DictionaryView extends StatefulWidget {
  const DictionaryView({super.key});
  @override
  State<DictionaryView> createState() => _DictionaryViewState();
}

class _DictionaryViewState extends State<DictionaryView> {
  final _ctrl = DictionaryController();
  final _search = TextEditingController();
  List<WordEntry> _items = [];
  int _total = 0;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    _total = await _ctrl.count();
    await _doSearch('');
  }

  Future<void> _doSearch(String q) async {
    final d = await _ctrl.search(q);
    setState(() => _items = d);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle)),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _search,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              labelText: 'Tim kiem ($_total tu)',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _search.clear();
                  _doSearch('');
                },
              ),
            ),
            onChanged: _doSearch,
          ),
        ),
        Expanded(
          child: _items.isEmpty
              ? const Center(child: Text('Khong co ket qua'))
              : ListView.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final w = _items[i];
                    return ListTile(
                      leading: const Icon(Icons.menu_book),
                      title: Text(w.word,
                          style:
                              const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(w.meaning),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}
