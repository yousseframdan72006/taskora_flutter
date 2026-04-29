import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class EmployeesStatsRepo {
  final Dio _dio;
  EmployeesStatsRepo(this._dio);

  Future<ApiResult<List<dynamic>>> getStats() async {
    try {
      final response = await _dio.get(ApiConstants.analyticsEmployeesStats);
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(data as List<dynamic>);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
