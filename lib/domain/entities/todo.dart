class Todo {
  final String id;
  final String name;

  const Todo({required this.id, required this.name});

  factory Todo.fromName(String name) {
    final trimmed = name.trim();
    return Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: trimmed,
    );
  }
}
