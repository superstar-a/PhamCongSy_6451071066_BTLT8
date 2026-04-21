import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'apps/app.dart';
import 'utils/constants.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('=== ${AppConstants.appTitle} - MSSV: ${AppConstants.mssv} ===');
  if (kDebugMode) {
    print('MSSV: ${AppConstants.mssv}');
  }
  runApp(const NotesCategoryApp());
}
