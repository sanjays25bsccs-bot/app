import 'package:material_ui/material_ui.dart' show Scrollable;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App shell renders requested navigation destinations', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('Your dashboard'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('Team'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Navigation switches between all requested screens', (tester) async {
    await tester.pumpWidget(const RainWaterApp());

    await tester.tap(find.text('Projects'));
    await tester.pumpAndSettle();
    expect(find.text('Your workspace starts here'), findsOneWidget);

    await tester.tap(find.text('Team'));
    await tester.pumpAndSettle();
    expect(find.text('Build your team'), findsOneWidget);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('You’re all caught up'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Personalize your workspace'), findsOneWidget);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('Your dashboard'), findsOneWidget);
  });

  testWidgets('Dashboard summarizes student work and upcoming activity', (tester) async {
    await tester.pumpWidget(const RainWaterApp());

    expect(find.text('Student work summary'), findsOneWidget);
    expect(find.text('Active projects'), findsOneWidget);
    expect(find.text('Campus garden study'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Upcoming deadlines'),
      300,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Upcoming deadlines'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Recent tasks'),
      300,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Recent tasks'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Collect soil samples'),
      300,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Submit field observations'), findsOneWidget);
    expect(find.text('Collect soil samples'), findsOneWidget);
  });
}
