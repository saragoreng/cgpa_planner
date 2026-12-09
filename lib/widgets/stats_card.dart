import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/gpa.dart';

/// Header card for one semester: its name, GPA, credit hours and course count.
/// Tinted with the theme's primary colour so it stands apart from the
/// course cards listed under it.
class StatsCard extends StatelessWidget {
  final String semester;
  final List<Course> courses;

  const StatsCard({super.key, required this.semester, required this.courses});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onColor = theme.colorScheme.onPrimaryContainer;
    final faded = onColor.withValues(alpha: 0.7);
    final count = courses.length;

    return Card(
      elevation: 0,
      color: theme.colorScheme.primaryContainer,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SEMESTER',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: faded,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    semester,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: onColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${formatCh(totalCredits(courses))} credit hours · '
                    '$count ${count == 1 ? 'course' : 'courses'}',
                    style: theme.textTheme.bodyMedium?.copyWith(color: onColor),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  gpaOf(courses).toStringAsFixed(2),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: onColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'GPA',
                  style: theme.textTheme.labelMedium?.copyWith(color: faded),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
