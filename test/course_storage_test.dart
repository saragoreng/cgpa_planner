import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cgpa_planner/data/sample_courses.dart';
import 'package:cgpa_planner/services/course_storage.dart';

void main() {
  test('nothing saved yet -> load returns null', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await CourseStorage().load(), isNull);
  });

  test('save then load gives back the same courses', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = CourseStorage();
    await storage.save(sampleCourses);
    final loaded = await storage.load();
    expect(loaded!.length, 8);
    expect(loaded.first.code, 'CCLM 2020');
    expect(loaded.first.creditHours, 0.5);
    expect(loaded[1].creditHours, 3.0); // int 3 in JSON comes back as double
    expect(loaded.last.grade, 'A');
  });

  test(
    'an empty list is saved as empty, not treated as first launch',
    () async {
      SharedPreferences.setMockInitialValues({});
      final storage = CourseStorage();
      await storage.save([]);
      expect(await storage.load(), isEmpty);
    },
  );
}
