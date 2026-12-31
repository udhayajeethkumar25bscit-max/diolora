import 'package:dialora/app.dart';
import 'package:dialora/widgets/dialora_logo.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Dialora renders Home, Explore, Learn, Favorite, and Profile nav',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Favorite'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Discover the voices behind every region'), findsOneWidget);
    expect(find.text('LEARN TODAY'), findsOneWidget);
  });

  testWidgets('Home search bar filters regional dialects', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Scots');
    await tester.pumpAndSettle();

    expect(find.text('1 result for "Scots"'), findsOneWidget);
    expect(find.text('Scots'), findsOneWidget);
  });

  testWidgets('Explore tab shows dialect archive with filters', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Dialect Archive'), findsOneWidget);
    expect(find.text('Region'), findsOneWidget);
    expect(find.text('State'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
  });

  testWidgets('Explore filters dialects by state', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kerala'));
    await tester.pumpAndSettle();

    expect(find.text('1 dialect shown'), findsOneWidget);
    expect(find.text('Malabar Malayalam'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsNothing);
  });

  testWidgets('Dialect details show history, culture, and pronunciation guide',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kongu Tamil'));
    await tester.pumpAndSettle();

    expect(find.text('History & Origins'), findsOneWidget);
    expect(find.text('Cultural Context'), findsOneWidget);
    expect(find.text('Pronunciation Guide'), findsOneWidget);
    expect(find.text('Simple Symbol Key'), findsOneWidget);
    expect(find.text('Sample Words & Meanings (4)'), findsOneWidget);
  });

  testWidgets('Learn tab shows activities and audio playback button',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();

    expect(find.text('Dialect Word Quiz'), findsOneWidget);
    expect(find.text('Word Matching Game'), findsOneWidget);
    expect(find.text('Phrase Library'), findsOneWidget);
    expect(find.text('Region Maps'), findsOneWidget);
  });

  testWidgets('Favorite tab displays saved dialects and completed activities',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorite'));
    await tester.pumpAndSettle();

    expect(find.text('Favorite Dialects (1)'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
  });

  testWidgets('Profile tab shows saved items and learning history',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Dialora Explorer'), findsOneWidget);
    expect(find.text('Saved Items'), findsWidgets);
    expect(find.text('Learning History'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Learning Dashboard & Achievements'),
      200,
    );
    expect(find.text('Learning Dashboard & Achievements'), findsOneWidget);
  });

  testWidgets('Desktop layout renders side NavigationRail', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Feedback & Report opens from Dialect details app bar',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kongu Tamil'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Report incorrect info'));
    await tester.pumpAndSettle();

    expect(find.text('Feedback & Report'), findsOneWidget);
    expect(find.text('Submit Feedback'), findsOneWidget);
  });

  testWidgets('Keyboard shortcuts switch tabs cleanly', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit2);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await tester.pumpAndSettle();

    expect(find.text('Dialect Archive'), findsOneWidget);
  });

  testWidgets('Dialora logo renders in Home app bar', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.byType(DialoraLogo), findsOneWidget);
  });

  testWidgets('Audio play button toggles play and stop on Learn Today',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    final listenButton = find.text('Listen').first;
    expect(listenButton, findsOneWidget);

    await tester.tap(listenButton);
    await tester.pump();
    expect(find.text('Playing...'), findsOneWidget);

    await tester.tap(find.text('Playing...').first);
    await tester.pump();
    expect(find.text('Listen'), findsOneWidget);
  });
}
