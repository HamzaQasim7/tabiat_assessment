import 'package:tabiat_assessment/domain/entities/todo.dart';
import 'package:tabiat_assessment/domain/repositories/todo_repository.dart';

class GetTodosUseCase {
  final TodoRepository repository;

  GetTodosUseCase(this.repository);

  List<Todo> call() {
    return repository.getTodos();
  }
}
