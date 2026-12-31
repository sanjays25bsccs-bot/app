import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rainwater_calculator/screens/projects_screen.dart';
import 'package:rainwater_calculator/services/project_store.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Creates and reloads a project with teammates and a deadline', (
    tester,
  ) async {
    const store = ProjectStore();
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ProjectsScreen(store: store)),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('New project'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('project-title-field')),
      'Pollinator garden',
    );
    await tester.enterText(
      find.byKey(const ValueKey('project-description-field')),
      'Plan and plant a small pollinator garden.',
    );
    await tester.enterText(
      find.byKey(const ValueKey('project-members-field')),
      'Alex Rivera, Jordan Lee',
    );

    await tester.ensureVisible(
      find.byKey(const ValueKey('project-deadline-button')),
    );
    await tester.tap(find.byKey(const ValueKey('project-deadline-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('create-project-submit')));
    await tester.pumpAndSettle();

    expect(find.text('Pollinator garden'), findsOneWidget);
    expect(find.text('Plan and plant a small pollinator garden.'), findsOneWidget);
    expect(find.text('Team members'), findsOneWidget);
    expect(find.text('Alex Rivera'), findsOneWidget);
    expect(find.text('Jordan Lee'), findsOneWidget);
    expect(find.text('Deadline'), findsOneWidget);

    final savedProjects = await store.loadProjects();
    expect(savedProjects, hasLength(1));
    expect(savedProjects.single.project.title, 'Pollinator garden');
    expect(savedProjects.single.members, hasLength(2));
    expect(savedProjects.single.team.memberStudentIds, hasLength(2));
    expect(savedProjects.single.deadline.dueAt, isNotNull);
    await expectLater(
      store.addProject(savedProjects.single),
      throwsA(isA<ProjectStoreException>()),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ProjectsScreen(store: store)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pollinator garden'), findsOneWidget);
    expect(find.text('Alex Rivera'), findsOneWidget);
    expect(find.text('Jordan Lee'), findsOneWidget);

    await tester.tap(find.text('Manage tasks (0)'));
    await tester.pumpAndSettle();
    expect(find.text('Project tasks'), findsOneWidget);
    expect(find.text('No tasks yet'), findsOneWidget);
  });
}
