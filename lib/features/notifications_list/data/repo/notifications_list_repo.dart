import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/models/notification_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class NotificationsListRepo {
  final Dio _dio;
  NotificationsListRepo(this._dio);

  Future<ApiResult<List<NotificationModel>>> getAll() async {
    try {
      final response = await _dio.get(ApiConstants.notifications);
      if (kDebugMode) {
        print('🔔 Notifications raw response: ${response.data}');
      }
      // Handle both: { data: [...] } and plain [...]
      dynamic raw = response.data;
      if (raw is Map) raw = raw['data'] ?? raw['notifications'] ?? raw;
      final list = (raw as List<dynamic>)
          .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiSuccess(list);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> markAsRead(String id) async {
    try {
      await _dio.put('${ApiConstants.notifications}/$id/read');
      return const ApiSuccess('Marked as read');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  /// Marks every notification as read in one request.
  Future<ApiResult<String>> markAllAsRead() async {
    try {
      await _dio.put(ApiConstants.notificationsReadAll);
      return const ApiSuccess('All marked as read');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
