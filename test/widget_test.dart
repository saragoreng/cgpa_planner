import 'package:flutter_test/flutter_test.dart';
import 'package:cgpa_planner/main.dart';

void main() {
  testWidgets('app starts on the course list with the sample GPA',
      (tester) async {
    await tester.pumpWidget(const CgpaPlannerApp());
    expect(find.text('My Courses'), findsOneWidget);
    expect(find.text('GPA 3.53 · 15 credit hours'), findsOneWidget);
  });
}
