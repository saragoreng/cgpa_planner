import 'package:flutter/material.dart';

import 'shell_screen.dart';

void main() => runApp(const CgpaPlannerApp());

class CgpaPlannerApp extends StatelessWidget {
  const CgpaPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CGPA Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ShellScreen(),
    );
  }
}
