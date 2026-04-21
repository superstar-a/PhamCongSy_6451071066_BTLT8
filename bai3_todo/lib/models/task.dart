class Task {
  final int? id;
  final String title;
  final bool isDone;

  Task({this.id, required this.title, this.isDone = false});

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'isDone': isDone ? 1 : 0,
      };

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isDone': isDone,
      };

  factory Task.fromMap(Map<String, dynamic> m) => Task(
        id: m['id'] as int?,
        title: m['title'] as String? ?? '',
        isDone: (m['isDone'] ?? 0) == 1,
      );

  factory Task.fromJson(Map<String, dynamic> m) => Task(
        id: m['id'] as int?,
        title: m['title'] as String? ?? '',
        isDone: m['isDone'] == true,
      );
}
