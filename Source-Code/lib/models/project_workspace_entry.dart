import 'deadline.dart';
import 'project.dart';
import 'student.dart';
import 'task.dart';
import 'team.dart';

class ProjectWorkspaceEntry {
  ProjectWorkspaceEntry({
    required this.project,
    required this.team,
    required List<Student> members,
    required this.deadline,
    List<Task> tasks = const [],
  })  : members = List.unmodifiable(members),
        tasks = List.unmodifiable(tasks);

  final Project project;
  final Team team;
  final List<Student> members;
  final Deadline deadline;
  final List<Task> tasks;

  ProjectWorkspaceEntry copyWith({
    Project? project,
    List<Task>? tasks,
  }) =>
      ProjectWorkspaceEntry(
        project: project ?? this.project,
        team: team,
        members: members,
        deadline: deadline,
        tasks: tasks ?? this.tasks,
      );

  Map<String, Object?> toMap() => {
        'project': project.toMap(),
        'team': team.toMap(),
        'members': members.map((member) => member.toMap()).toList(),
        'deadline': deadline.toMap(),
        'tasks': tasks.map((task) => task.toMap()).toList(),
      };

  factory ProjectWorkspaceEntry.fromMap(Map<String, Object?> map) {
    final rawMembers = map['members'];
    final rawTasks = map['tasks'];
    if (rawMembers is! List) {
      throw const FormatException('Project members must be a list.');
    }
    if (rawTasks != null && rawTasks is! List) {
      throw const FormatException('Project tasks must be a list.');
    }

    return ProjectWorkspaceEntry(
      project: Project.fromMap(
        Map<String, Object?>.from(map['project'] as Map),
      ),
      team: Team.fromMap(Map<String, Object?>.from(map['team'] as Map)),
      members: rawMembers
          .map(
            (member) => Student.fromMap(
              Map<String, Object?>.from(member as Map),
            ),
          )
          .toList(),
      deadline: Deadline.fromMap(
        Map<String, Object?>.from(map['deadline'] as Map),
      ),
      tasks: rawTasks == null
          ? const []
          : (rawTasks as List)
              .map(
                (task) => Task.fromMap(
                  Map<String, Object?>.from(task as Map),
                ),
              )
              .toList(),
    );
  }
}
