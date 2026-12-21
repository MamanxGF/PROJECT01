import 'package:flutter_test/flutter_test.dart';
import 'package:project1_weather/app.dart';

void main() {
  testWidgets('renders the PROJECT1 weather dashboard', (tester) async {
    await tester.pumpWidget(const Project1App());

    expect(find.text('PROJECT1'), findsOneWidget);
    expect(find.text('YOUR ACTIVE LOCATION'), findsOneWidget);
    expect(find.text('PT HWASEUNG INDONESIA · JEPARA'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Smart Rain Alert'),
      300,
    );
    expect(find.text('Smart Rain Alert'), findsOneWidget);
  });
}
