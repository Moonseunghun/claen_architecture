import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';

abstract interface class TodoRepositories {
  Future<Result<List<Todo>>> getTodos();
  Future<Result<Todo>> createTodo(String title);
  Future<Result<Todo>> updateTodo(Todo todo);
  Future<Result<void>> deleteTodo(String id);
}