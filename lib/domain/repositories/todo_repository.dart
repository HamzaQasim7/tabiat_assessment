import 'package:tabiat_assessment/domain/entities/todo.dart';

abstract class TodoRepository {
  List<Todo> getTodos();
  bool add(String name);
  bool remove(String id);
  bool existsByName(String name);
}
