class Progress {
  factory Progress({
    required int completedItems,
    required int totalItems,
    required DateTime updatedAt,
  }) {
    if (completedItems < 0) {
      throw ArgumentError.value(completedItems, 'completedItems', 'Must be non-negative.');
    }
    if (totalItems < 0) {
      throw ArgumentError.value(totalItems, 'totalItems', 'Must be non-negative.');
    }
    if (completedItems > totalItems) {
      throw ArgumentError.value(
        completedItems,
        'completedItems',
        'Cannot exceed totalItems.',
      );
    }

    return Progress._(
      completedItems: completedItems,
      totalItems: totalItems,
      updatedAt: updatedAt,
    );
  }

  const Progress._({
    required this.completedItems,
    required this.totalItems,
    required this.updatedAt,
  });

  final int completedItems;
  final int totalItems;
  final DateTime updatedAt;

  double get fraction =>
      totalItems == 0 ? 0 : completedItems / totalItems;

  int get percentage => (fraction * 100).round();

  Map<String, Object?> toMap() => {
        'completedItems': completedItems,
        'totalItems': totalItems,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Progress.fromMap(Map<String, Object?> map) => Progress(
        completedItems: map['completedItems'] as int,
        totalItems: map['totalItems'] as int,
        updatedAt: DateTime.parse(map['updatedAt'] as String),
      );
}
