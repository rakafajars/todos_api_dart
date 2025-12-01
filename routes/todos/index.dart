import 'package:dart_frog/dart_frog.dart';
import 'package:my_project/repositories/todo_repository.dart';
import 'package:my_project/utils/response_helper.dart' as ResponseHelper;

Future<Response> onRequest(RequestContext context) async {
  final TodoRepository todoRepository = context.read<TodoRepository>();

  switch (context.request.method) {
    case HttpMethod.get:
      final todos = todoRepository.getTodos();
      return ResponseHelper.successResponse(
        message: 'Todos fetched successfully',
        data: todos,
      );
    case HttpMethod.post:
      final body = await context.request.json() as Map<String, dynamic>;
      try {
        final todo = todoRepository.addTodo(body['title'] as String);
        return ResponseHelper.successResponse(
          message: 'Todo added successfully',
          data: todo,
        );
      } catch (e) {
        return ResponseHelper.errorResponse(
          message: 'Failed to add todo',
          statusCode: 500,
        );
      }
    default:
      return ResponseHelper.errorResponse(
        message: 'Method not allowed',
        statusCode: 405,
      );
  }
}
