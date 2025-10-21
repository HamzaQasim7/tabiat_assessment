import 'package:tabiat_assessment/domain/repositories/todo_repository.dart';

class RemoveTodoUseCase {
  final TodoRepository repository;

  RemoveTodoUseCase(this.repository);

  bool call(String id) {
    return repository.remove(id);
  }
}
