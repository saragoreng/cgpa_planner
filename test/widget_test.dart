import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cgpa_planner/main.dart';

void main() {
  testWidgets('first launch shows the sample courses and GPA', (tester) async {
    SharedPreferences.setMockInitialValues({}); // empty storage = first launch
    await tester.pumpWidget(const CgpaPlannerApp());
    await tester.pumpAndSettle(); // wait for the async load to finish
    expect(find.text('My Courses'), findsOneWidget);
    expect(find.text('CGPA 3.89 · 18.5 credit hours'), findsOneWidget);
  });
}
