class Team {
  Team({
    required this.id,
    required this.name,
    required this.description,
    required this.ownerStudentId,
    required this.createdAt,
    List<String> memberStudentIds = const [],
    List<String> projectIds = const [],
  })  : memberStudentIds = List.unmodifiable(memberStudentIds),
        projectIds = List.unmodifiable(projectIds);

  final String id;
  final String name;
  final String description;
  final String ownerStudentId;
  final DateTime createdAt;
  final List<String> memberStudentIds;
  final List<String> projectIds;

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'ownerStudentId': ownerStudentId,
        'createdAt': createdAt.toIso8601String(),
        'memberStudentIds': memberStudentIds,
        'projectIds': projectIds,
      };

  factory Team.fromMap(Map<String, Object?> map) => Team(
        id: map['id'] as String,
        name: map['name'] as String,
        description: map['description'] as String,
        ownerStudentId: map['ownerStudentId'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
        memberStudentIds: List<String>.from(map['memberStudentIds'] as List),
        projectIds: List<String>.from(map['projectIds'] as List),
      );
}
