import 'package:flutter/material.dart';

import '../models/course.dart';
import '../widgets/confirm_delete_dialog.dart';
import 'course_form_screen.dart';

/// Detail screen. Owner: Afiqah Najla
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

  Future<void> _editCourse(BuildContext context) async {
    // Pass the selected course so the form opens with its values filled in.
    final editedCourse = await Navigator.push<Course>(
      context,
      MaterialPageRoute(
        builder: (_) => CourseFormScreen(course: course),
      ),
    );

    // Going back without saving returns null.
    if (!context.mounted || editedCourse == null) return;

    onUpdate(editedCourse);
    Navigator.pop(context);
  }

  Future<void> _deleteCourse(BuildContext context) async {
    final confirmed = await showDeleteConfirmDialog(context, course);
    if (!context.mounted || !confirmed) return;

    onDelete(course.id);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Course details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.code,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        course.name,
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width:16),
                Chip(
                  label: Text(
                    course.grade,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.school_outlined),
                    title: const Text('Credit hours'),
                    subtitle: Text(formatCh(course.creditHours)),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.calendar_month_outlined),
                    title: const Text('Semester'),
                    subtitle: Text(course.semester),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _editCourse(context),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _deleteCourse(context),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
