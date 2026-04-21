import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../views/dictionary_view.dart';

class DictionaryApp extends StatelessWidget {
  const DictionaryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.purple, useMaterial3: true),
      home: const DictionaryView(),
    );
  }
}
