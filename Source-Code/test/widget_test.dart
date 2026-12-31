import 'package:dialora/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Dialora app shell renders navigation and dialects',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Dialora'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Phrases'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
  });

  testWidgets('Switching to Phrases tab displays category filters',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Phrases'));
    await tester.pumpAndSettle();

    expect(find.text('Greeting'), findsWidgets);
    expect(find.text('Daily Life'), findsWidgets);
  });
}
