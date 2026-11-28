import '../models/course.dart';

/// Dummy data: a real IIUM semester (2 2024/2025). Shown the first time the
/// app runs, before anything has been saved. Expected: GPA 3.89, 18.5 CH.
const List<Course> sampleCourses = [
  Course(
    id: '1',
    code: 'CCLM 2020',
    name: 'Leadership and Management',
    creditHours: 0.5,
    grade: 'A',
    semester: '2 2024/2025',
  ),
  Course(
    id: '2',
    code: 'CSCI 2302',
    name: 'Digital Systems Fundamental',
    creditHours: 3,
    grade: 'A',
    semester: '2 2024/2025',
  ),
  Course(
    id: '3',
    code: 'CSCI 2303',
    name: 'Principles of IT Security',
    creditHours: 3,
    grade: 'A-',
    semester: '2 2024/2025',
  ),
  Course(
    id: '4',
    code: 'CSCI 2304',
    name: 'Intelligent Systems',
    creditHours: 3,
    grade: 'A',
    semester: '2 2024/2025',
  ),
  Course(
    id: '5',
    code: 'CSCI 3300',
    name: 'Operating Systems',
    creditHours: 3,
    grade: 'A',
    semester: '2 2024/2025',
  ),
  Course(
    id: '6',
    code: 'INFO 3307',
    name: 'Human Computer Interaction',
    creditHours: 3,
    grade: 'A-',
    semester: '2 2024/2025',
  ),
  Course(
    id: '7',
    code: 'SCSH 2163',
    name: 'Usrah in Action 1',
    creditHours: 1,
    grade: 'A',
    semester: '2 2024/2025',
  ),
  Course(
    id: '8',
    code: 'UNGS 2290',
    name: 'Knowledge and Civilization in Islam',
    creditHours: 2,
    grade: 'A',
    semester: '2 2024/2025',
  ),
];
