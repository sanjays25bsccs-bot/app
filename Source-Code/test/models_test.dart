import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/deadline.dart';
import 'package:rainwater_calculator/models/model_enums.dart';
import 'package:rainwater_calculator/models/progress.dart';
import 'package:rainwater_calculator/models/project.dart';
import 'package:rainwater_calculator/models/project_workspace_entry.dart';
import 'package:rainwater_calculator/models/student.dart';
import 'package:rainwater_calculator/models/task.dart';
import 'package:rainwater_calculator/models/team.dart';

void main() {
  final createdAt = DateTime.utc(2026, 12, 31, 10);

  group('workspace model serialization', () {
    test('Student round-trips and keeps team IDs immutable', () {
      final student = Student(
        id: 'student-1',
        fullName: 'Sam Student',
        email: 'sam@example.test',
        courseName: 'Environmental Science',
        yearOfStudy: 2,
        teamIds: ['team-1'],
      );

      expect(Student.fromMap(student.toMap()).toMap(), student.toMap());
      expect(() => student.teamIds.add('team-2'), throwsUnsupportedError);
    });

    test('Team round-trips membership and project IDs', () {
      final team = Team(
        id: 'team-1',
        name: 'Greenhouse group',
        description: 'Campus growing study',
        ownerStudentId: 'student-1',
        memberStudentIds: ['student-1', 'student-2'],
        projectIds: ['project-1'],
        createdAt: createdAt,
      );

      expect(Team.fromMap(team.toMap()).toMap(), team.toMap());
      expect(() => team.projectIds.add('project-2'), throwsUnsupportedError);
    });

    test('Project round-trips status, progress, and optional deadline', () {
      final project = Project(
        id: 'project-1',
        teamId: 'team-1',
        title: 'Campus garden study',
        description: 'Track garden growth.',
        courseName: 'Environmental Science',
        status: ProjectStatus.active,
        progress: Progress(
          completedItems: 3,
          totalItems: 5,
          updatedAt: createdAt,
        ),
        createdAt: createdAt,
        dueAt: createdAt.add(const Duration(days: 10)),
      );

      expect(Project.fromMap(project.toMap()).toMap(), project.toMap());
    });

    test('Project workspace entries without tasks load as an empty task list', () {
      final project = Project(
        id: 'project-1',
        teamId: 'team-1',
        title: 'Campus garden study',
        description: 'Track garden growth.',
        courseName: 'Environmental Science',
        status: ProjectStatus.active,
        progress: Progress(
          completedItems: 0,
          totalItems: 0,
          updatedAt: createdAt,
        ),
        createdAt: createdAt,
      );
      final team = Team(
        id: 'team-1',
        name: 'Garden group',
        description: '',
        ownerStudentId: 'student-1',
        createdAt: createdAt,
      );
      final entry = ProjectWorkspaceEntry(
        project: project,
        team: team,
        members: [
          Student(
            id: 'student-1',
            fullName: 'Sam Student',
          ),
        ],
        deadline: Deadline(
          id: 'deadline-1',
          projectId: project.id,
          title: project.title,
          dueAt: createdAt,
        ),
      );
      final oldMap = entry.toMap()..remove('tasks');

      expect(ProjectWorkspaceEntry.fromMap(oldMap).tasks, isEmpty);
    });

    test('Task round-trips enums and optional assignee and dates', () {
      final task = Task(
        id: 'task-1',
        projectId: 'project-1',
        title: 'Collect soil samples',
        description: 'Collect three samples from the garden.',
        status: TaskStatus.inProgress,
        priority: TaskPriority.high,
        createdAt: createdAt,
        assigneeStudentId: 'student-1',
        dueAt: createdAt.add(const Duration(days: 1)),
      );

      expect(Task.fromMap(task.toMap()).toMap(), task.toMap());
    });

    test('Deadline round-trips optional task reference and completion state', () {
      final deadline = Deadline(
        id: 'deadline-1',
        projectId: 'project-1',
        taskId: 'task-1',
        title: 'Submit field observations',
        dueAt: createdAt.add(const Duration(days: 2)),
      );

      expect(Deadline.fromMap(deadline.toMap()).toMap(), deadline.toMap());
    });
  });

  group('Progress', () {
    test('calculates fraction and percentage with a safe empty total', () {
      final progress = Progress(
        completedItems: 3,
        totalItems: 4,
        updatedAt: createdAt,
      );
      final emptyProgress = Progress(
        completedItems: 0,
        totalItems: 0,
        updatedAt: createdAt,
      );

      expect(progress.fraction, 0.75);
      expect(progress.percentage, 75);
      expect(emptyProgress.fraction, 0);
    });

    test('rejects invalid item counts', () {
      expect(
        () => Progress(
          completedItems: -1,
          totalItems: 2,
          updatedAt: createdAt,
        ),
        throwsArgumentError,
      );
      expect(
        () => Progress(
          completedItems: 3,
          totalItems: 2,
          updatedAt: createdAt,
        ),
        throwsArgumentError,
      );
    });
  });
}
