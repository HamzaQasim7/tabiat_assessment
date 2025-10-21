import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tabiat_assessment/data/repositories/in_memory_todo_repository.dart';
import 'package:tabiat_assessment/domain/usecases/add_todo.dart';
import 'package:tabiat_assessment/domain/usecases/get_todos.dart';
import 'package:tabiat_assessment/domain/usecases/remove_todo.dart';
import 'package:tabiat_assessment/presentation/viewmodels/todo_view_model.dart';
import 'package:tabiat_assessment/presentation/views/todo_page.dart';

void main() {
  final repository = InMemoryTodoRepository();
  final getTodos = GetTodosUseCase(repository);
  final addTodo = AddTodoUseCase(repository);
  final removeTodo = RemoveTodoUseCase(repository);

  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoViewModel(
        getTodos: getTodos,
        addTodo: addTodo,
        removeTodo: removeTodo,
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tabiat Assessment',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TodoPage(),
    );
  }
}
