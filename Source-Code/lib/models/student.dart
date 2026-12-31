class Student {
  Student({
    required this.id,
    required this.fullName,
    required this.email,
    required this.courseName,
    required this.yearOfStudy,
    List<String> teamIds = const [],
    this.avatarUrl,
  }) : teamIds = List.unmodifiable(teamIds);

  final String id;
  final String fullName;
  final String email;
  final String courseName;
  final int yearOfStudy;
  final List<String> teamIds;
  final String? avatarUrl;

  Map<String, Object?> toMap() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'courseName': courseName,
        'yearOfStudy': yearOfStudy,
        'teamIds': teamIds,
        'avatarUrl': avatarUrl,
      };

  factory Student.fromMap(Map<String, Object?> map) => Student(
        id: map['id'] as String,
        fullName: map['fullName'] as String,
        email: map['email'] as String,
        courseName: map['courseName'] as String,
        yearOfStudy: map['yearOfStudy'] as int,
        teamIds: List<String>.from(map['teamIds'] as List),
        avatarUrl: map['avatarUrl'] as String?,
      );
}
