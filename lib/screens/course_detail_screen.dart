import 'package:flutter/material.dart';

import '../models/course.dart';

/// Detail screen. Owner: Member 4.
///
/// The list screen gives us the course plus two callbacks:
///   onUpdate(editedCourse) - call after the edit form returns a course
///   onDelete(course.id)    - call after the user confirms delete
/// After either one, Navigator.pop(context) back to the list.
class CourseDetailScreen extends StatelessWidget {
  final Course course;
  final void Function(Course course) onUpdate;
  final void Function(String id) onDelete;

  const CourseDetailScreen({
    super.key,
    required this.course,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Placeholder for Milestone 1. Member 4 adds: GradeChip badge,
    // Edit button (opens CourseFormScreen(course: course)),
    // Delete button (confirm dialog from Member 3).
    return Scaffold(
      appBar: AppBar(title: Text(course.code)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(course.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('${formatCh(course.creditHours)} credit hours'),
            Text('Grade: ${course.grade}'),
            Text('Semester: ${course.semester}'),
          ],
        ),
      ),
    );
  }
}
