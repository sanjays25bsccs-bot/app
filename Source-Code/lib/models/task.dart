import 'model_enums.dart';

class Task {
  const Task({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.assigneeStudentId,
    this.dueAt,
    this.completedAt,
  });

  final String id;
  final String projectId;
  final String title;
  final String description;
  final TaskStatus status;
  final TaskPriority priority;
  final DateTime createdAt;
  final String? assigneeStudentId;
  final DateTime? dueAt;
  final DateTime? completedAt;

  Map<String, Object?> toMap() => {
        'id': id,
        'projectId': projectId,
        'title': title,
        'description': description,
        'status': status.name,
        'priority': priority.name,
        'createdAt': createdAt.toIso8601String(),
        'assigneeStudentId': assigneeStudentId,
        'dueAt': dueAt?.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
      };

  factory Task.fromMap(Map<String, Object?> map) => Task(
        id: map['id'] as String,
        projectId: map['projectId'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        status: TaskStatus.values.byName(map['status'] as String),
        priority: TaskPriority.values.byName(map['priority'] as String),
        createdAt: DateTime.parse(map['createdAt'] as String),
        assigneeStudentId: map['assigneeStudentId'] as String?,
        dueAt: map['dueAt'] == null
            ? null
            : DateTime.parse(map['dueAt'] as String),
        completedAt: map['completedAt'] == null
            ? null
            : DateTime.parse(map['completedAt'] as String),
      );
}
