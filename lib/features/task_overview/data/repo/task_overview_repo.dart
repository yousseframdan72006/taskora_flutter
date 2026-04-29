import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class TaskOverviewRepo {
  final Dio _dio;
  TaskOverviewRepo(this._dio);

  Future<ApiResult<Map<String, dynamic>>> getOverview() async {
    try {
      final response = await _dio.get(ApiConstants.analyticsTaskOverview);
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(data as Map<String, dynamic>);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
