import 'package:flutter/foundation.dart';
import 'package:tabiat_assessment/domain/entities/todo.dart';
import 'package:tabiat_assessment/domain/usecases/add_todo.dart';
import 'package:tabiat_assessment/domain/usecases/get_todos.dart';
import 'package:tabiat_assessment/domain/usecases/remove_todo.dart';

class TodoViewModel extends ChangeNotifier {
  final GetTodosUseCase getTodos;
  final AddTodoUseCase addTodo;
  final RemoveTodoUseCase removeTodo;

  TodoViewModel({
    required this.getTodos,
    required this.addTodo,
    required this.removeTodo,
  });

  String input = '';

  List<Todo> get items => getTodos();

  bool get canAdd => input.trim().isNotEmpty;

  void updateInput(String value) {
    input = value;
    notifyListeners();
  }

  bool add() {
    final success = addTodo(input);
    if (success) {
      input = '';
      notifyListeners();
    } else {
      notifyListeners();
    }
    return success;
  }

  bool remove(String id) {
    final success = removeTodo(id);
    if (success) {
      notifyListeners();
    }
    return success;
  }
}
