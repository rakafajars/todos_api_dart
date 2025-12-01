import 'package:my_project/models/todo.dart';
import 'package:my_project/repositories/todo_repository.dart';

class TodoService {
  final TodoRepository todoRepository;
  TodoService({required this.todoRepository});

  List<Todo> getTodos() {
    return todoRepository.getTodos();
  }

  Todo getTodoById(String id) {
    return todoRepository.getTodoById(id);
  }

  Todo addTodo(String title) {
    return todoRepository.addTodo(title);
  }

  Todo updateTodo(String id, String title, bool isDone) {
    return todoRepository.updateTodo(id, title, isDone);
  }

  bool deleteTodo(String id) {
    return todoRepository.deleteTodo(id);
  }
}
