import 'package:dart_frog/dart_frog.dart';
import 'package:my_project/repositories/todo_repository.dart';
import 'package:my_project/utils/response_helper.dart' as ResponseHelper;

Future<Response> onRequest(RequestContext context, String id) async {
  final todoRepository = context.read<TodoRepository>();

  switch (context.request.method) {
    case HttpMethod.get:
      try {
        final todo = todoRepository.getTodoById(id);
        return ResponseHelper.successResponse(
          message: 'Todo fetched successfully',
          data: todo,
        );
      } catch (e) {
        return ResponseHelper.errorResponse(
          message: 'Todo not found',
          statusCode: 404,
        );
      }
    case HttpMethod.put:
      final body = await context.request.json() as Map<String, dynamic>;
      try {
        final todo = todoRepository.updateTodo(
          id,
          body['title'] as String,
          body['isDone'] as bool,
        );
        return ResponseHelper.successResponse(
          message: 'Todo updated successfully',
          data: todo,
        );
      } catch (e) {
        return ResponseHelper.errorResponse(
          message: 'Failed to update todo',
          statusCode: 404,
        );
      }
    case HttpMethod.delete:
      final success = todoRepository.deleteTodo(id);
      if (success) {
        return ResponseHelper.successResponse(
          message: 'Todo deleted successfully',
        );
      } else {
        return ResponseHelper.errorResponse(
          message: 'Todo not found',
          statusCode: 404,
        );
      }
    default:
      return ResponseHelper.errorResponse(
        message: 'Method not allowed',
        statusCode: 405,
      );
  }
}
