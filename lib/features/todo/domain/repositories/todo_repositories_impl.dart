import 'package:flutter_practice/core/failure.dart';
import 'package:flutter_practice/core/result.dart';
import 'package:flutter_practice/features/todo/data/datasources/todo_local_datasource.dart';
import 'package:flutter_practice/features/todo/data/models/todo_models.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';

class TodoRepositoriesImpl implements TodoRepositories{
  final TodoLocalDatasource local;

  TodoRepositoriesImpl(this.local);

  @override
  Future<Result<Todo>> createTodo(String title) async {
    try{
      final models = await local.insert(title);
      return Ok(models.toEntity());
    } catch (e){
      return Err(const UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> deleteTodo(String id) async {
    try {
      await local.delete(id);
      return Ok(null);
    } catch (e) {
      return Err(const UnexpectedFailure());
    }
  }

  @override
  Future<Result<List<Todo>>> getTodos() async {
    try{
      final models = await local.getAll();
      return Ok(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Err(const UnexpectedFailure());
    }
  }

  @override
  Future<Result<Todo>> updateTodo(Todo todo) async {
    try {
      final updated = await local.update(TodoModels.fromEntity(todo));
      print("====================${updated}");
      return Ok(updated.toEntity());
    }catch (e) {
      return Err(const UnexpectedFailure());
    }
  }

}