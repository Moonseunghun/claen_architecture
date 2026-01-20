import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';

class DeleteTodos {
  final TodoRepositories repo;

  DeleteTodos(this.repo);

  Future<Result<void>> call(String id) => repo.deleteTodo(id);
}