import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('App shell renders requested navigation destinations', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('RainWater'), findsOneWidget);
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
    expect(find.text('RainWater'), findsOneWidget);
  });
}
