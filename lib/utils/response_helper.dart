import 'dart:convert';
import 'package:dart_frog/dart_frog.dart';

class ResponseHelper {
  final bool success;
  final String message;
  final dynamic data;
  final int statusCode;

  ResponseHelper({
    required this.success,
    required this.message,
    this.data,
    required this.statusCode,
  });

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data,
      };
}

Response successResponse({
  required String message,
  dynamic data,
  int statusCode = 200,
}) {
  final response = ResponseHelper(
    success: true,
    message: message,
    data: data,
    statusCode: statusCode,
  );

  return Response(
    statusCode: statusCode,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(response.toJson()),
  );
}

Response errorResponse({
  required String message,
  dynamic data,
  int statusCode = 400,
}) {
  final response = ResponseHelper(
    success: false,
    message: message,
    data: data,
    statusCode: statusCode,
  );

  return Response(
    statusCode: statusCode,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(response.toJson()),
  );
}
