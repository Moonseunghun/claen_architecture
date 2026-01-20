import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';

class UpdateTodos {
  final TodoRepositories repo;

  UpdateTodos(this.repo);

  Future<Result<Todo>> call(Todo todo) => repo.updateTodo(todo);
}