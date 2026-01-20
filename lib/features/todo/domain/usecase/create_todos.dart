import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';

class CreateTodos {
  final TodoRepositories repo;

  CreateTodos(this.repo);

  Future<Result<Todo>> call(String title) => repo.createTodo(title);
}