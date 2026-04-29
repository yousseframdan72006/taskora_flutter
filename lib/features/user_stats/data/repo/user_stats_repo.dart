import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class UserStatsRepo {
  final Dio _dio;
  UserStatsRepo(this._dio);

  Future<ApiResult<Map<String, dynamic>>> getStats(String userId) async {
    try {
      final response = await _dio.get('${ApiConstants.users}/$userId/task-stats');
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(data as Map<String, dynamic>);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
