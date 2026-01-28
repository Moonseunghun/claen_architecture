import 'package:flutter_practice/features/todo/data/models/todo_models.dart';

abstract interface class TodoLocalDatasource {
  Future<List<TodoModels>> getAll();
  Future<TodoModels> insert(String title);
  Future<TodoModels> update(TodoModels todo);
  Future<TodoModels> delete(String id);
}

class TodoDbMemory implements TodoLocalDatasource{
  final List<TodoModels> _store = [];



  @override
  Future<TodoModels> delete(String id) {
    _store.removeWhere((e) => e.id == id);
    throw UnimplementedError();
  }

  @override
  Future<List<TodoModels>> getAll() async => List.unmodifiable(_store);
  // 수정 불가능한 데이터 구조를 생성하는 dart 문법 unmodifiable


  @override
  Future<TodoModels> insert(String title) async {
    final model = TodoModels(id: DateTime.now().microsecondsSinceEpoch.toString(), title: title, isDone: false);

    _store.insert(0, model);
    print("model123 ${model}");
    return model;
  }

  @override
  Future<TodoModels> update(TodoModels todo) async {
    final idx = _store.indexWhere((e) => e.id == todo.id);
    if(idx >= 0) _store[idx] = todo;
    // TODO: implement update
    return todo;
    throw UnimplementedError();
  }

}