import 'package:flutter_practice/features/todo/data/datasources/todo_local_datasource.dart';
import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories.dart';
import 'package:flutter_practice/features/todo/domain/repositories/todo_repositories_impl.dart';
import 'package:flutter_practice/features/todo/domain/usecase/create_todos.dart';
import 'package:flutter_practice/features/todo/domain/usecase/delete_todos.dart';
import 'package:flutter_practice/features/todo/domain/usecase/get_todos.dart';
import 'package:flutter_practice/features/todo/domain/usecase/update_todos.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/todo_notifier.dart';

final todoLocalDbProvider = Provider<TodoLocalDatasource>((ref) {
  return TodoDbMemory();
});

final todoRepositoryProvider = Provider<TodoRepositories>((ref) {
  return TodoRepositoriesImpl(ref.watch(todoLocalDbProvider));
});


//usecase
final getTodoProvider = Provider((ref) => GetTodos(ref.watch(todoRepositoryProvider)));
final createTodoProvider = Provider((ref) => CreateTodos(ref.watch(todoRepositoryProvider)));
final deleteTodoProvider = Provider((ref) => DeleteTodos(ref.watch(todoRepositoryProvider)));
final updateTodoProvider = Provider((ref) => UpdateTodos(ref.watch(todoRepositoryProvider)));

final todoNotifierProvider = AsyncNotifierProvider<TodoNotifier , List<Todo>>(TodoNotifier.new);