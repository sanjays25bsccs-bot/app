import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rainwater_calculator/models/deadline.dart';
import 'package:rainwater_calculator/models/model_enums.dart';
import 'package:rainwater_calculator/models/progress.dart';
import 'package:rainwater_calculator/models/project.dart';
import 'package:rainwater_calculator/models/project_workspace_entry.dart';
import 'package:rainwater_calculator/models/student.dart';
import 'package:rainwater_calculator/models/team.dart';
import 'package:rainwater_calculator/screens/project_task_board_screen.dart';
import 'package:rainwater_calculator/services/project_store.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Adds and edits tasks while persisting project progress', (
    tester,
  ) async {
    const store = ProjectStore();
    final createdAt = DateTime.utc(2026, 12, 1);
    final projectId = 'project-task-test';
    final teamId = 'team-task-test';
    final member = Student(
      id: 'student-task-test',
      fullName: 'Casey Student',
      teamIds: [teamId],
    );
    final entry = ProjectWorkspaceEntry(
      project: Project(
        id: projectId,
        teamId: teamId,
        title: 'Flower bed plan',
        description: 'Plan the campus flower bed.',
        courseName: 'Botany',
        status: ProjectStatus.active,
        progress: Progress(
          completedItems: 0,
          totalItems: 0,
          updatedAt: createdAt,
        ),
        createdAt: createdAt,
        dueAt: createdAt.add(const Duration(days: 30)),
      ),
      team: Team(
        id: teamId,
        name: 'Flower bed team',
        description: 'Project teammates.',
        ownerStudentId: member.id,
        memberStudentIds: [member.id],
        projectIds: [projectId],
        createdAt: createdAt,
      ),
      members: [member],
      deadline: Deadline(
        id: 'deadline-task-test',
        projectId: projectId,
        title: 'Flower bed plan',
        dueAt: createdAt.add(const Duration(days: 30)),
      ),
    );
    await store.addProject(entry);
    final storedEntry = (await store.loadProjects()).single;

    await tester.pumpWidget(
      MaterialApp(
        home: ProjectTaskBoardScreen(entry: storedEntry, store: store),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('add-task-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('task-title-field')),
      'Collect seed samples',
    );
    await tester.enterText(
      find.byKey(const ValueKey('task-description-field')),
      'Collect samples from three flower varieties.',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('task-deadline-button')),
    );
    await tester.tap(find.byKey(const ValueKey('task-deadline-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('save-task-button')));
    await tester.pumpAndSettle();

    expect(find.text('Collect seed samples'), findsOneWidget);
    expect(
      find.text('Collect samples from three flower varieties.'),
      findsOneWidget,
    );
    expect(find.text('To do'), findsOneWidget);

    final createdEntry = (await store.loadProjects()).single;
    expect(createdEntry.tasks, hasLength(1));
    expect(createdEntry.project.progress.totalItems, 1);
    expect(createdEntry.project.progress.completedItems, 0);

    await tester.tap(find.byTooltip('Edit task Collect seed samples'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('task-title-field')),
      'Collect and label seed samples',
    );
    await tester.enterText(
      find.byKey(const ValueKey('task-description-field')),
      'Label three samples for the garden study.',
    );
    await tester.tap(find.byKey(const ValueKey('save-task-button')));
    await tester.pumpAndSettle();

    expect(find.text('Collect and label seed samples'), findsOneWidget);
    expect(find.text('Label three samples for the garden study.'), findsOneWidget);
    expect(find.text('Collect seed samples'), findsNothing);

    final editedEntry = (await store.loadProjects()).single;
    expect(editedEntry.tasks, hasLength(1));
    expect(editedEntry.tasks.single.title, 'Collect and label seed samples');
    expect(editedEntry.project.progress.totalItems, 1);
  });
}
