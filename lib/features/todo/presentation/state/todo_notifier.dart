import 'dart:async';

import 'package:flutter_practice/features/todo/domain/entities/todo.dart';
import 'package:flutter_practice/features/todo/presentation/providers/todo_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result.dart';

class TodoNotifier extends AsyncNotifier<List<Todo>> {
  @override
  Future<List<Todo>> build() async {
    final usecase = ref.watch(getTodoProvider);
    final result = await usecase();

    return switch (result) {
      Ok(value: final todos) => todos,
      Err(failure: final f) => throw Exception(f.message),
    };
  }

  Future<void> add(String title) async {
    final usecase = ref.read(createTodoProvider);
    final result = await usecase(title);

    switch (result) {
      case Ok(value: final created):
        state = AsyncData([created, ...?state.value]);
      case Err(failure: final f):
        state = AsyncError(Exception(f.message), StackTrace.current);
    }
  }

  Future<void> toggleDown (Todo todo) async {
    final usecase = ref.read(updateTodoProvider);
    final updatedTodo = todo.copyWith(isDone: !todo.isDone);
    final result = usecase(updatedTodo);

    switch (result) {
      case Ok(value: final update) :
      final current = state.value ?? [];
      state = AsyncData([
        for (final t in current) if (t.id == update.id) update else t
      ]);
      case Err(failure: final f):
        state = AsyncError(Exception(f.message), StackTrace.current);
    }
  }

  Future<void> refreshList() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async => build());
  }

}