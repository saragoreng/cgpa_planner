import '../models/course.dart';

/// Dummy data from the topic sheet. Shown the first time the app runs
/// (before anything has been saved), and used for Milestone 1.
const List<Course> sampleCourses = [
  Course(id: '1', code: 'CSCD 2311', name: 'Mobile App Development',
      creditHours: 3, grade: 'A-', semester: '1 2026/2027'),
  Course(id: '2', code: 'MATH 1110', name: 'Precalculus',
      creditHours: 4, grade: 'B', semester: '1 2026/2027'),
  Course(id: '3', code: 'CSCD 2101', name: 'Data Structures',
      creditHours: 3, grade: 'A', semester: '1 2026/2027'),
  Course(id: '4', code: 'RKUD 2010', name: 'Islamic Values',
      creditHours: 2, grade: 'A', semester: '1 2026/2027'),
  Course(id: '5', code: 'ARKI 1005', name: 'Arch. Graphics',
      creditHours: 3, grade: 'B+', semester: '1 2026/2027'),
];
