import 'progress.dart';
import 'model_enums.dart';

class Project {
  const Project({
    required this.id,
    required this.teamId,
    required this.title,
    required this.description,
    required this.courseName,
    required this.status,
    required this.progress,
    required this.createdAt,
    this.dueAt,
  });

  final String id;
  final String teamId;
  final String title;
  final String description;
  final String courseName;
  final ProjectStatus status;
  final Progress progress;
  final DateTime createdAt;
  final DateTime? dueAt;

  Project copyWith({Progress? progress}) => Project(
        id: id,
        teamId: teamId,
        title: title,
        description: description,
        courseName: courseName,
        status: status,
        progress: progress ?? this.progress,
        createdAt: createdAt,
        dueAt: dueAt,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'teamId': teamId,
        'title': title,
        'description': description,
        'courseName': courseName,
        'status': status.name,
        'progress': progress.toMap(),
        'createdAt': createdAt.toIso8601String(),
        'dueAt': dueAt?.toIso8601String(),
      };

  factory Project.fromMap(Map<String, Object?> map) => Project(
        id: map['id'] as String,
        teamId: map['teamId'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        courseName: map['courseName'] as String,
        status: ProjectStatus.values.byName(map['status'] as String),
        progress: Progress.fromMap(
          Map<String, Object?>.from(map['progress'] as Map),
        ),
        createdAt: DateTime.parse(map['createdAt'] as String),
        dueAt: map['dueAt'] == null
            ? null
            : DateTime.parse(map['dueAt'] as String),
      );
}