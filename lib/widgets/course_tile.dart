import 'package:flutter/material.dart';

import '../models/course.dart';
import 'grade_chip.dart';

class CourseTile extends StatelessWidget {
  final Course course;
  final VoidCallback onTap;

  const CourseTile({super.key, required this.course, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        title: Text(
          course.code,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${course.name} · ${formatCh(course.creditHours)} CH'),
        trailing: GradeChip(grade: course.grade),
        onTap: onTap,
      ),
    );
  }
}
