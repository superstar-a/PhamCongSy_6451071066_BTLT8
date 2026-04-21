import 'package:flutter/material.dart';
import '../utils/constants.dart';

class MssvBanner extends StatelessWidget {
  const MssvBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      color: Colors.deepOrange.shade50,
      child: Text('MSSV: ${AppConstants.mssv}',
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.deepOrange)),
    );
  }
}
