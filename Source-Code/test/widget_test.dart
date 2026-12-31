import 'package:dialora/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Dialora app shell renders Home page and search bar',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Phrases'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Discover the voices behind every region'), findsOneWidget);
  });

  testWidgets('Home search bar filters regional dialects', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Scots');
    await tester.pumpAndSettle();

    expect(find.text('1 result for "Scots"'), findsOneWidget);
    expect(find.text('Scots'), findsOneWidget);
  });
}
