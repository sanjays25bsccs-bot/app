class Deadline {
  const Deadline({
    required this.id,
    required this.projectId,
    required this.title,
    required this.dueAt,
    this.taskId,
    this.isComplete = false,
  });

  final String id;
  final String projectId;
  final String? taskId;
  final String title;
  final DateTime dueAt;
  final bool isComplete;

  Map<String, Object?> toMap() => {
        'id': id,
        'projectId': projectId,
        'taskId': taskId,
        'title': title,
        'dueAt': dueAt.toIso8601String(),
        'isComplete': isComplete,
      };

  factory Deadline.fromMap(Map<String, Object?> map) => Deadline(
        id: map['id'] as String,
        projectId: map['projectId'] as String,
        taskId: map['taskId'] as String?,
        title: map['title'] as String,
        dueAt: DateTime.parse(map['dueAt'] as String),
        isComplete: map['isComplete'] as bool,
      );
}
