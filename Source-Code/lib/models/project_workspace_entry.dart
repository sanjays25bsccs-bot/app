import 'deadline.dart';
import 'project.dart';
import 'student.dart';
import 'team.dart';

class ProjectWorkspaceEntry {
  ProjectWorkspaceEntry({
    required this.project,
    required this.team,
    required List<Student> members,
    required this.deadline,
  }) : members = List.unmodifiable(members);

  final Project project;
  final Team team;
  final List<Student> members;
  final Deadline deadline;

  Map<String, Object?> toMap() => {
        'project': project.toMap(),
        'team': team.toMap(),
        'members': members.map((member) => member.toMap()).toList(),
        'deadline': deadline.toMap(),
      };

  factory ProjectWorkspaceEntry.fromMap(Map<String, Object?> map) {
    final rawMembers = map['members'];
    if (rawMembers is! List) {
      throw const FormatException('Project members must be a list.');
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
    );
  }
}
