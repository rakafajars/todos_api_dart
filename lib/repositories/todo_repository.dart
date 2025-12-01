import 'package:my_project/models/todo.dart';
import 'package:uuid/uuid.dart';

abstract class TodoRepository {
  List<Todo> getTodos();
  Todo getTodoById(String id);
  Todo addTodo(String title);
  Todo updateTodo(String id, String title, bool isDone);
  bool deleteTodo(String id);
}

class TodoRepositoryImpl implements TodoRepository {
  final List<Todo> _todos = [];
  final uuid = const Uuid();
  @override
  List<Todo> getTodos() {
    return _todos;
  }

  @override
  Todo getTodoById(String id) {
    return _todos.firstWhere((todo) => todo.id == id);
  }

  @override
  Todo addTodo(String title) {
    final todo = Todo(id: uuid.v4(), title: title);
    _todos.add(todo);
    return todo;
  }

  @override
  Todo updateTodo(String id, String title, bool isDone) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = _todos[index].copyWith(title: title, isDone: isDone);
      _todos[index] = todo;
      return todo;
    } else {
      throw Exception('Todo not found');
    }
  }

  @override
  bool deleteTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos.removeAt(index);
      return true;
    }
    return false;
  }
}
