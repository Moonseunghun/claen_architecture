import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';

class GetTodos {
  final TodoRepositories repo;

  GetTodos(this.repo);

  Future<Result<List<Todo>>> call () => repo.getTodos();

}