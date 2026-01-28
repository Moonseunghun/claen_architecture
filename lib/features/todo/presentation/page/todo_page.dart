import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/todo_providers.dart';
import '../../domain/entities/todo.dart';

class TodoPage extends ConsumerWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todoNotifierProvider);
    final notifier = ref.read(todoNotifierProvider.notifier);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(hintText: 'Add todo'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isEmpty) return;
                    notifier.add(text);
                    controller.clear();
                  },
                  child: const Text('Add'),
                )
              ],
            ),
          ),
          Expanded(
            child: todosAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (todos) => ListView.separated(
                itemCount: todos.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final Todo t = todos[i];
                  return ListTile(
                    title: Text(
                      t.title,
                      style: TextStyle(
                        decoration: t.isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    leading: Checkbox(
                      value: t.isDone,
                      onChanged: (_) => notifier.toggleDown(t),
                    ),
                    // trailing: IconButton(
                    //   icon: const Icon(Icons.delete),
                    //   onPressed: () => notifier.remove(t.id),
                    // ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
