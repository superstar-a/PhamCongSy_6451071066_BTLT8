import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../views/note_list_view.dart';

class NotesCategoryApp extends StatelessWidget {
  const NotesCategoryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const NoteListView(),
    );
  }
}
