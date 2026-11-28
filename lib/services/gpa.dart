import '../models/course.dart';

/// IIUM undergraduate grading scale (Senate, effective Semester 1 2016/2017).
/// Letter grade -> grade point. A lookup table instead of a chain of if-statements.
const Map<String, double> gradePoints = {
  'A': 4.00,
  'A-': 3.67,
  'B+': 3.33,
  'B': 3.00,
  'B-': 2.67,
  'C+': 2.33,
  'C': 2.00,
  'D': 1.67,
  'D-': 1.33,
  'E': 1.00,
  'F': 0.00,
};

/// All valid grades, best first. The add/edit form's dropdown uses this list.
final List<String> grades = gradePoints.keys.toList();

/// Sum of credit hours.
double totalCredits(List<Course> courses) =>
    courses.fold(0.0, (sum, c) => sum + c.creditHours);

/// GPA = sum of (grade point x credit hours) / total credit hours.
/// Returns 0.0 for an empty list so we never divide by zero.
double gpaOf(List<Course> courses) {
  final credits = totalCredits(courses);
  if (credits == 0) return 0.0;
  final points = courses.fold(
    0.0,
    (sum, c) => sum + (gradePoints[c.grade] ?? 0.0) * c.creditHours,
  );
  return points / credits;
}

/// GPA for one semester only (the topic's twist).
double semesterGpa(List<Course> courses, String semester) =>
    gpaOf(courses.where((c) => c.semester == semester).toList());
