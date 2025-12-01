import 'package:dart_frog/dart_frog.dart';
import 'package:my_project/repositories/todo_repository.dart';

final _todoRepository = TodoRepositoryImpl();

Handler middleware(Handler handler) {
  return handler.use(requestLogger()).use(
        provider<TodoRepository>((context) => _todoRepository),
      );
}
