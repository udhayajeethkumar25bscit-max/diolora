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
    expect(find.text('Archive'), findsOneWidget);
    expect(find.text('Phrases'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Discover the voices behind every region'), findsOneWidget);
    expect(find.text('LEARN TODAY'), findsOneWidget);
  });

  testWidgets('Learn Today lesson can be marked as learned', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Mark Learned'), findsOneWidget);
    await tester.tap(find.text('Mark Learned'));
    await tester.pumpAndSettle();

    expect(find.text('Learned!'), findsOneWidget);
  });

  testWidgets('Home search bar filters regional dialects', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Scots');
    await tester.pumpAndSettle();

    expect(find.text('1 result for "Scots"'), findsOneWidget);
    expect(find.text('Scots'), findsOneWidget);
  });

  testWidgets('Archive tab displays dialect cards with name, region, and language',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();

    expect(find.text('Dialect Archive'), findsOneWidget);
    expect(find.text('Region'), findsOneWidget);
    expect(find.text('State'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
    expect(find.text('Coimbatore & Erode, India'), findsOneWidget);
    expect(find.text('Tamil'), findsWidgets);
  });

  testWidgets('Archive filters dialects by state', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kerala'));
    await tester.pumpAndSettle();

    expect(find.text('1 dialect shown'), findsOneWidget);
    expect(find.text('Malabar Malayalam'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsNothing);
  });

  testWidgets('Dialect details page shows history and pronunciation guide',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kongu Tamil'));
    await tester.pumpAndSettle();

    expect(find.text('History & Origins'), findsOneWidget);
    expect(find.text('Cultural Context'), findsOneWidget);
    expect(find.text('Pronunciation Guide'), findsOneWidget);
    expect(find.text('Simple Symbol Key'), findsOneWidget);
    expect(find.text('Sample Words & Meanings (4)'), findsOneWidget);
    expect(find.text('Ennanga'), findsOneWidget);
  });

  testWidgets('Audio playback button toggles on dialect phrases',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Phrases'));
    await tester.pumpAndSettle();

    final listenButton = find.text('Listen').first;
    expect(listenButton, findsOneWidget);

    await tester.tap(listenButton);
    await tester.pump();

    expect(find.text('Playing...'), findsOneWidget);
  });

  testWidgets('Dialect Word Quiz opens from Home screen', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Dialect Word Quiz'), 200);
    await tester.tap(find.text('Dialect Word Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Dialect Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 5'), findsOneWidget);
    expect(find.text('What does this word mean?'), findsOneWidget);
  });

  testWidgets('Word Matching Game opens from Home screen', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Word Matching Game'), 200);
    await tester.tap(find.text('Word Matching Game'));
    await tester.pumpAndSettle();

    expect(find.text('Words'), findsOneWidget);
    expect(find.text('Meanings'), findsOneWidget);
    expect(find.text('Matched: 0/5'), findsOneWidget);
  });

  testWidgets('Favorite button saves dialect to Saved tab', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Favorite Dialects (1)'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
  });

  testWidgets('Personal Learning Dashboard opens from Home app bar',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Learning Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Learning Dashboard'), findsOneWidget);
    expect(find.text('PERSONAL PROGRESS'), findsOneWidget);
    expect(find.text('Achievements'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Progress by Dialect'), 200);
    expect(find.text('Progress by Dialect'), findsOneWidget);
  });

  testWidgets('Completed Learn Today activity appears in Saved tab',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mark Learned'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Completed Activities (1)'), findsOneWidget);
  });

  testWidgets('Contribution form opens from Home and submits dialect info',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Contribute a Dialect'), 200);
    await tester.tap(find.text('Contribute a Dialect'));
    await tester.pumpAndSettle();

    expect(find.text('Contribute Dialect'), findsOneWidget);
    expect(find.text('Submit Dialect'), findsOneWidget);
  });

  testWidgets('Submit Word & Audio form opens from Home screen',
      (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Submit Word & Audio'), 200);
    await tester.tap(find.text('Submit Word & Audio'));
    await tester.pumpAndSettle();

    expect(find.text('Word / Expression'), findsOneWidget);
    expect(find.text('Audio File / Clip Reference'), findsOneWidget);
  });

  testWidgets('Dialect Region Maps opens from Home screen', (tester) async {
    await tester.pumpWidget(const DialoraApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Dialect Region Maps'), 200);
    await tester.tap(find.text('Dialect Region Maps'));
    await tester.pumpAndSettle();

    expect(find.text('11.0168° N, 76.9558° E'), findsOneWidget);
    expect(find.text('Explore Kongu Tamil'), findsOneWidget);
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
}
