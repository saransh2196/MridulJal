import 'package:dio/dio.dart';

/// A user-facing error message extracted from a failed API call.
/// Backend errors arrive either as `{ "error": "..." }` (our controllers)
/// or `{ "errors": [{ "message": "...", "field": "..." }] }` (VineJS 422s
/// and the framework's own 401 responses).
class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  factory ApiException.fromDioException(DioException e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;

    if (data is Map) {
      if (data['error'] is String) {
        return ApiException(data['error'] as String, statusCode: statusCode);
      }
      final errors = data['errors'];
      if (errors is List && errors.isNotEmpty && errors.first is Map) {
        final first = errors.first as Map;
        final message = first['message'] ?? 'Request failed';
        return ApiException(message.toString(), statusCode: statusCode);
      }
    }

    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      return ApiException('Could not reach the server. Check your connection.');
    }

    return ApiException(e.message ?? 'Something went wrong', statusCode: statusCode);
  }

  @override
  String toString() => message;
}
