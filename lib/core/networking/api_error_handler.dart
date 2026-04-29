import 'package:dio/dio.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static String handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    }
    return 'An unexpected error occurred';
  }

  static String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please check your internet connection.';

      case DioExceptionType.connectionError:
        return 'No internet connection. Please try again.';

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response);

      case DioExceptionType.cancel:
        return 'Request was cancelled.';

      default:
        return error.message ?? 'Something went wrong. Please try again.';
    }
  }

  static String _handleStatusCode(Response? response) {
    if (response == null) return 'Server error. Please try again.';

    final data = response.data;
    String? serverMessage;

    if (data is Map) {
      serverMessage = _extractValidationErrors(data) ??
          data['message']?.toString() ??
          data['error']?.toString();
    }

    switch (response.statusCode) {
      case 400:
        return serverMessage ?? 'Bad request.';
      case 401:
        return serverMessage ?? 'Unauthorized. Please login again.';
      case 403:
        return serverMessage ?? 'You don\'t have permission.';
      case 404:
        return serverMessage ?? 'Resource not found.';
      case 422:
        return serverMessage ?? 'Validation failed. Check your inputs.';
      case 429:
        return 'Too many requests. Please slow down.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return serverMessage ?? 'Error ${response.statusCode}. Try again.';
    }
  }

  static String? _extractValidationErrors(Map data) {
    final errors = data['errors'];
    if (errors is Map) {
      final messages = <String>[];
      errors.forEach((key, value) {
        if (value is List) messages.addAll(value.map((e) => e.toString()));
      });
      return messages.isNotEmpty ? messages.join('\n') : null;
    }
    return null;
  }
}
