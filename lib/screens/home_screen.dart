import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

enum FilterOption { all, active, done }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  FilterOption _filter = FilterOption.all;

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context);
    final todos = _filter == FilterOption.all
        ? todoProvider.todos
        : _filter == FilterOption.active
            ? todoProvider.activeTodos
            : todoProvider.doneTodos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do Mini'),
        actions: [
          PopupMenuButton<FilterOption>(
            onSelected: (value) {
              setState(() {
                _filter = value;
              });
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: FilterOption.all,
                child: Text('All'),
              ),
              const PopupMenuItem(
                value: FilterOption.active,
                child: Text('Active'),
              ),
              const PopupMenuItem(
                value: FilterOption.done,
                child: Text('Done'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          //input text
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Tambahkan Tugas (min 3 karakter)',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    todoProvider.addTodo(_controller.text);
                    _controller.clear();
                  },
                ),
              ),
            ),
          ),
          //jumlah tugas aktif
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Jumlah tugas aktif: ${todoProvider.activeTodos.length}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) {
                      todoProvider.toggleTodoStatus(
                          todoProvider.todos.indexOf(todo));
                    },
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      // ambil index asli di list utama
                      final actualIndex =
                          todoProvider.todos.indexOf(todo);
                      final removedTodo =
                          todoProvider.removeTodoAt(actualIndex);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Item dihapus'),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () {
                              todoProvider.insertTodoAt(
                                  actualIndex, removedTodo);
                            },
                          ),
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}