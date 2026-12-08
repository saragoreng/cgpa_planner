import 'package:flutter/material.dart';

class GradeChip extends StatelessWidget {
  final String grade;

  const GradeChip({super.key, required this.grade});

  Color _colorFor(String g) {
    if (g.startsWith('A')) return Colors.green;
    if (g.startsWith('B')) return Colors.blue;
    if (g.startsWith('C')) return Colors.orange;
    return Colors.red; // D, D-, E, F
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(grade);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        grade,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
