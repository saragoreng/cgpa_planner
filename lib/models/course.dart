/// One course on the student's semester plan.
class Course {
  final String id; // unique, so edit/delete still hit the right course when the list is filtered
  final String code; // e.g. 'CSCD 2311'
  final String name; // e.g. 'Mobile App Development'
  final double creditHours; // double, because some IIUM courses are 0.5 CH
  final String grade; // e.g. 'A-'
  final String semester; // e.g. '1 2026/2027'

  const Course({
    required this.id,
    required this.code,
    required this.name,
    required this.creditHours,
    required this.grade,
    required this.semester,
  });

  /// Make a copy with some fields changed (used by the edit form).
  Course copyWith({
    String? code,
    String? name,
    double? creditHours,
    String? grade,
    String? semester,
  }) =>
      Course(
        id: id, // the id never changes
        code: code ?? this.code,
        name: name ?? this.name,
        creditHours: creditHours ?? this.creditHours,
        grade: grade ?? this.grade,
        semester: semester ?? this.semester,
      );

  /// Object -> Map, so it can be turned into JSON text and saved.
  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'name': name,
        'creditHours': creditHours,
        'grade': grade,
        'semester': semester,
      };

  /// Map (decoded from saved JSON text) -> Object.
  factory Course.fromJson(Map<String, dynamic> j) => Course(
        id: j['id'],
        code: j['code'],
        name: j['name'],
        creditHours: (j['creditHours'] as num).toDouble(),
        grade: j['grade'],
        semester: j['semester'],
      );
}

/// Credit hours for display: 3.0 -> '3', 0.5 -> '0.5'.
String formatCh(double ch) =>
    ch == ch.roundToDouble() ? ch.toInt().toString() : ch.toString();
