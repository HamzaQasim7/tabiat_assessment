import 'package:tabiat_assessment/domain/repositories/todo_repository.dart';

class AddTodoUseCase {
  final TodoRepository repository;

  AddTodoUseCase(this.repository);

  bool call(String name) {
    return repository.add(name);
  }
}
