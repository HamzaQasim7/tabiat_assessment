import 'package:tabiat_assessment/domain/entities/todo.dart';
import 'package:tabiat_assessment/domain/repositories/todo_repository.dart';

class InMemoryTodoRepository implements TodoRepository {
  final List<Todo> _items = [];

  @override
  List<Todo> getTodos() {
    return List.unmodifiable(_items);
  }

  @override
  bool add(String name) {
    final normalized = name.trim().toLowerCase();
    if (normalized.isEmpty) return false;
    if (_items.any((t) => t.name.trim().toLowerCase() == normalized)) {
      return false;
    }
    _items.insert(0, Todo.fromName(name));
    return true;
  }

  @override
  bool remove(String id) {
    final index = _items.indexWhere((t) => t.id == id);
    if (index == -1) return false;
    _items.removeAt(index);
    return true;
  }

  @override
  bool existsByName(String name) {
    final normalized = name.trim().toLowerCase();
    return _items.any((t) => t.name.trim().toLowerCase() == normalized);
  }
}
