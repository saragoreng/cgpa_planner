import 'package:flutter/material.dart';

import '../models/course.dart';

/// Add/edit form. Owner: Member 3.
///
/// course == null  -> add mode: on Save, create
///     Course(id: DateTime.now().millisecondsSinceEpoch.toString(), ...)
/// course != null  -> edit mode: pre-fill the fields, on Save use
///     widget.course!.copyWith(...) so the id stays the same.
/// Either way, finish with Navigator.pop(context, theCourse).
/// The grade dropdown should use `grades` from services/gpa.dart.
class CourseFormScreen extends StatefulWidget {
  final Course? course;

  const CourseFormScreen({super.key, this.course});

  @override
  State<CourseFormScreen> createState() => _CourseFormScreenState();
}

class _CourseFormScreenState extends State<CourseFormScreen> {
  bool get _isEdit => widget.course != null;

  @override
  Widget build(BuildContext context) {
    // Placeholder for Milestone 1.
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit course' : 'Add course')),
      body: const Center(child: Text('Form coming soon')),
    );
  }
}
