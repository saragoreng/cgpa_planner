import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../models/course.dart';
import '../services/gpa.dart';
import 'course_detail_screen.dart';
import 'course_form_screen.dart';

/// List screen.
/// State + add/update/delete: Sara. UI in build(): Member 2.
class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  // ---------- State (Sara) ----------
  // The one list the whole app works on. Starts as a copy of the sample data;
  // step 5 will load it from storage instead.
  final List<Course> _courses = List.of(sampleCourses);

  void _add(Course course) => setState(() => _courses.add(course));

  // Find by id (not by position), so it still works when the list is filtered.
  void _update(Course course) => setState(() {
        final i = _courses.indexWhere((c) => c.id == course.id);
        if (i != -1) _courses[i] = course;
      });

  void _delete(String id) =>
      setState(() => _courses.removeWhere((c) => c.id == id));

  // ---------- Navigation ----------
  Future<void> _openAddForm() async {
    // The form returns the new Course with Navigator.pop, or null if cancelled.
    final course = await Navigator.push<Course>(
      context,
      MaterialPageRoute(builder: (_) => const CourseFormScreen()),
    );
    if (course != null) _add(course);
  }

  void _openDetail(Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailScreen(
          course: course,
          onUpdate: _update,
          onDelete: _delete,
        ),
      ),
    );
  }

  // ---------- UI (Member 2) ----------
  // Placeholder for Milestone 1. Member 2 replaces this with: stats card,
  // search field, semester groups, CourseTile + GradeChip, empty state.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Courses')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'GPA ${gpaOf(_courses).toStringAsFixed(2)} · '
              '${formatCh(totalCredits(_courses))} credit hours',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final c in _courses)
                  ListTile(
                    title: Text(c.name),
                    subtitle: Text('${c.code} · ${formatCh(c.creditHours)} CH'),
                    trailing: Text(c.grade),
                    onTap: () => _openDetail(c),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
