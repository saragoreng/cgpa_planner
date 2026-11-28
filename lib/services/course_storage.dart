import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/course.dart';

/// Saves the course list on the phone so it survives an app restart.
/// shared_preferences can only store simple values like text, so:
///   save: List<Course> -> List<Map> -> JSON text -> stored under 'courses'
///   load: the reverse.
class CourseStorage {
  static const _key = 'courses';

  /// Returns null if nothing has ever been saved (first launch),
  /// so the app knows to show the sample courses instead.
  Future<List<Course>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    return (jsonDecode(raw) as List)
        .map((j) => Course.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Course> courses) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(courses.map((c) => c.toJson()).toList()),
    );
  }
}
