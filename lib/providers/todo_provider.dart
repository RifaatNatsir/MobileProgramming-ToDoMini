import 'package:flutter/foundation.dart';
import '../models/todo.dart';

class TodoProvider with ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    if (title.trim().length >= 3) {
      _todos.add(Todo(title: title));
      notifyListeners();
    }
  }

  void toggleTodoStatus(int index) {
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  //hapus dan kembalikan item
  Todo removeTodoAt(int index) {
    final removed = _todos.removeAt(index);
    notifyListeners();
    return removed;
  }

  //undo
  void insertTodoAt(int index, Todo todo) {
    _todos.insert(index, todo);
    notifyListeners();
  }

  List<Todo> get activeTodos =>
      _todos.where((todo) => !todo.isDone).toList();

  List<Todo> get doneTodos =>
      _todos.where((todo) => todo.isDone).toList();
}
