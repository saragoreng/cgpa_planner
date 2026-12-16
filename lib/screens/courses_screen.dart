import 'package:flutter/material.dart';

import '../data/sample_courses.dart';
import '../models/course.dart';
import '../services/gpa.dart';
import '../services/course_storage.dart';
import '../widgets/course_tile.dart';
import '../widgets/stats_card.dart';
import 'course_detail_screen.dart';
import 'course_form_screen.dart';

/// List screen.
/// State + add/update/delete: Sara Iman. UI in build(): Sara Khadeja.
/// Swipe to delete + Undo (E4): Alya Balqis.
class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  // ---------- State (Sara Iman) ----------
  final _storage = CourseStorage();

  // The one list the whole app works on.
  final List<Course> _courses = [];
  bool _loading = true; // true until the saved list has been read

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Load once when the screen starts. First launch (nothing saved yet)
  // falls back to the sample courses.
  Future<void> _load() async {
    final saved = await _storage.load();
    if (!mounted) return; // screen was closed while we were loading
    setState(() {
      _courses
        ..clear()
        ..addAll(saved ?? sampleCourses);
      _loading = false;
    });
  }

  // Every change: update the list, redraw, then save.
  Future<void> _add(Course course) async {
    setState(() => _courses.add(course));
    await _storage.save(_courses);
  }

  // Find by id (not by position), so it still works when the list is filtered.
  Future<void> _update(Course course) async {
    setState(() {
      final i = _courses.indexWhere((c) => c.id == course.id);
      if (i != -1) _courses[i] = course;
    });
    await _storage.save(_courses);
  }

  Future<void> _delete(String id) async {
    setState(() => _courses.removeWhere((c) => c.id == id));
    await _storage.save(_courses);
  }

  // E4: delete with Undo (used by swipe-to-delete)
  void _deleteWithUndo(Course c) {
    final index = _courses.indexWhere((x) => x.id == c.id);
    _delete(c.id);
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${c.code} deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => _restore(index, c),
        ),
      ),
    );
  }

  // Put the course back at its old position, then save.
  Future<void> _restore(int index, Course c) async {
    setState(() {
      if (index >= 0 && index <= _courses.length) {
        _courses.insert(index, c);
      } else {
        _courses.add(c);
      }
    });
    await _storage.save(_courses);
  }

  // ---------- Navigation ----------
  Future<void> _openAddForm() async {
    // The form returns the new Course with Navigator.pop, or null if cancelled.
    final course = await Navigator.push<Course>(
      context,
      MaterialPageRoute(builder: (_) => const CourseFormScreen()),
    );
    if (course != null) await _add(course);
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

  // ---------- UI (Sara Khadeja) ----------
  // List screen UI: search, semester groups, CourseTile, empty state
  String _query = '';

  List<Course> get _visible {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _courses;
    return _courses
        .where(
          (c) =>
              c.code.toLowerCase().contains(q) ||
              c.name.toLowerCase().contains(q),
        )
        .toList();
  }

  // Semester groups in date order, oldest first.
  Map<String, List<Course>> get _bySemester {
    final groups = <String, List<Course>>{};
    for (final c in _visible) {
      groups.putIfAbsent(c.semester, () => []).add(c);
    }
    final semesters = groups.keys.toList()
      ..sort((a, b) => _semesterOrder(a).compareTo(_semesterOrder(b)));
    return {for (final s in semesters) s: groups[s]!};
  }

  // "2 2024/2025" -> 20242: the first year, then the semester number,
  // so 2 2024/2025 comes before 1 2025/2026. Anything else sorts last.
  int _semesterOrder(String semester) {
    final m = RegExp(r'^([1-3]) (\d{4})/\d{4}$').firstMatch(semester.trim());
    if (m == null) return 1 << 30;
    return int.parse(m.group(2)!) * 10 + int.parse(m.group(1)!);
  }

  Widget _buildEmpty() {
    final searching = _query.trim().isNotEmpty;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              searching ? Icons.search_off : Icons.school_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              searching ? 'No matching courses' : 'No courses yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'Try a different code or name.'
                  : 'Tap + to add your first course.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Courses')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search code or name',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'CGPA ${gpaOf(_courses).toStringAsFixed(2)} · '
                    '${formatCh(totalCredits(_courses))} credit hours',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Expanded(
                  child: _visible.isEmpty
                      ? _buildEmpty()
                      : ListView(
                          // room at the bottom so the + button doesn't cover
                          // the last course
                          padding: const EdgeInsets.only(bottom: 88),
                          children: [
                            for (final entry in _bySemester.entries) ...[
                              Padding(
                                // extra space above each semester separates
                                // the groups
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  20,
                                  16,
                                  0,
                                ),
                                child: StatsCard(
                                  semester: entry.key,
                                  courses: _courses
                                      .where((c) => c.semester == entry.key)
                                      .toList(),
                                ),
                              ),
                              for (final c in entry.value)
                                Dismissible(
                                  key: ValueKey(c.id),
                                  direction: DismissDirection.endToStart,
                                  background: Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 20),
                                    child: const Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                    ),
                                  ),
                                  onDismissed: (_) => _deleteWithUndo(c),
                                  child: CourseTile(
                                    course: c,
                                    onTap: () => _openDetail(c),
                                  ),
                                ),
                            ],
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
