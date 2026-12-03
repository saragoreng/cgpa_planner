import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/gpa.dart';

/// Displays statistics for the courses in one semester.
class StatsCard extends StatelessWidget {
  final String semester;
  final List<Course> courses;

  const StatsCard({
    super.key,
    required this.semester,
    required this.courses,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Semester $semester',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 24,
              runSpacing: 12,
              children: [
                Text(
                  'GPA ${gpaOf(courses).toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  '${formatCh(totalCredits(courses))} credit hours',
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  '${courses.length} courses',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}