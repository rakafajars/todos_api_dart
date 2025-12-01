/// A model representing a Todo item.
class Todo {
  /// Creates a new [Todo] instance.
  Todo({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  /// Creates a [Todo] from a JSON map.
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as String,
      title: json['title'] as String,
      isDone: json['isDone'] as bool,
    );
  }

  /// The unique identifier of the todo.
  final String id;

  /// The title or description of the todo.
  final String title;

  /// Whether the todo is completed.
  final bool isDone;

  /// Creates a copy of this [Todo] with the given fields replaced with the new values.
  Todo copyWith({
    String? id,
    String? title,
    bool? isDone,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }

  /// Converts this [Todo] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
    };
  }
}
