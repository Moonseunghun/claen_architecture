import 'package:flutter_practice/features/todo/domain/entities/todo.dart';

class TodoModels {
  final String id;
  final String title;
  final bool isDone;

  TodoModels({required this.id, required this.title, required this.isDone});

  Todo toEntity() => Todo(id: id, title: title, isDone: isDone);

  static TodoModels fromEntity(Todo e) => TodoModels(id: e.id, title: e.title, isDone: e.isDone);
}