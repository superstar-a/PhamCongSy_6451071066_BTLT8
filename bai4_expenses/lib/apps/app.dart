import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../views/expense_list_view.dart';

class ExpensesApp extends StatelessWidget {
  const ExpensesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const ExpenseListView(),
    );
  }
}
