import 'package:flutter/material.dart';

import '../models/course.dart';

/// "Delete course?" confirm dialog. Owner: Alya Balqis.
/// Returns true only if the user taps Delete.
Future<bool> showDeleteConfirmDialog(
  BuildContext context,
  Course course,
) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete course?'),
      content: Text('Delete ${course.code}?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return result ?? false;
}
