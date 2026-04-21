import 'package:flutter/material.dart';
import '../controllers/category_controller.dart';
import '../controllers/expense_controller.dart';
import '../models/category.dart';
import '../models/expense.dart';
import '../widgets/mssv_banner.dart';

class ExpenseEditView extends StatefulWidget {
  final Expense? expense;
  const ExpenseEditView({super.key, this.expense});
  @override
  State<ExpenseEditView> createState() => _ExpenseEditViewState();
}

class _ExpenseEditViewState extends State<ExpenseEditView> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  final _catCtrl = CategoryController();
  final _ctrl = ExpenseController();
  final _formKey = GlobalKey<FormState>();
  List<Category> _cats = [];
  int? _catId;

  @override
  void initState() {
    super.initState();
    if (widget.expense != null) {
      _amount.text = widget.expense!.amount.toString();
      _note.text = widget.expense!.note;
      _catId = widget.expense!.categoryId;
    }
    _load();
  }

  Future<void> _load() async {
    final d = await _catCtrl.getAll();
    setState(() {
      _cats = d;
      _catId ??= d.isNotEmpty ? d.first.id : null;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _catId == null) return;
    final e = Expense(
      id: widget.expense?.id,
      amount: double.parse(_amount.text.trim()),
      note: _note.text.trim(),
      categoryId: _catId!,
    );
    if (e.id == null) {
      await _ctrl.insert(e);
    } else {
      await _ctrl.update(e);
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.expense != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Sua chi tieu' : 'Them chi tieu'), actions: [
        if (editing)
          IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await _ctrl.delete(widget.expense!.id!);
                if (mounted) Navigator.pop(context, true);
              }),
      ]),
      body: Column(children: [
        const MssvBanner(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                controller: _amount,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                    labelText: 'So tien', border: OutlineInputBorder()),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Nhap so tien';
                  if (double.tryParse(v) == null) return 'Khong hop le';
                  return null;
                },
              ),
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
              TextFormField(
                controller: _note,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Ghi chu', border: OutlineInputBorder()),
              ),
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
        ),
      ]),
    );
  }
}
