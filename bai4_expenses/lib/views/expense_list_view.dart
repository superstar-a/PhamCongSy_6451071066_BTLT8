import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/expense_controller.dart';
import '../models/expense.dart';
import '../utils/constants.dart';
import '../widgets/mssv_banner.dart';
import 'expense_edit_view.dart';

class ExpenseListView extends StatefulWidget {
  const ExpenseListView({super.key});
  @override
  State<ExpenseListView> createState() => _ExpenseListViewState();
}

class _ExpenseListViewState extends State<ExpenseListView> {
  final _ctrl = ExpenseController();
  final _fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'd');
  List<Expense> _items = [];
  Map<String, double> _byCat = {};
  double _total = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final a = await _ctrl.getAll();
    final b = await _ctrl.sumByCategory();
    final t = await _ctrl.total();
    setState(() {
      _items = a;
      _byCat = b;
      _total = t;
    });
  }

  Future<void> _open([Expense? e]) async {
    final ok = await Navigator.push(context,
        MaterialPageRoute(builder: (_) => ExpenseEditView(expense: e)));
    if (ok == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle)),
      body: Column(children: [
        const MssvBanner(),
        Card(
          margin: const EdgeInsets.all(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tong chi: ${_fmt.format(_total)}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(),
                ..._byCat.entries.map((e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(e.key),
                          Text(_fmt.format(e.value)),
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ),
        Expanded(
          child: _items.isEmpty
              ? const Center(child: Text('Chua co chi tieu'))
              : ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (_, i) {
                    final e = _items[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      child: ListTile(
                        title: Text(_fmt.format(e.amount),
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('[${e.categoryName ?? "?"}] ${e.note}'),
                        onTap: () => _open(e),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await _ctrl.delete(e.id!);
                            _load();
                          },
                        ),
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
