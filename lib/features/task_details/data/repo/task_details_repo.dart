import 'package:dio/dio.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class TaskDetailsRepo {
  final Dio _dio;
  TaskDetailsRepo(this._dio);

  Future<ApiResult<TaskModel>> getDetails(String taskId) async {
    try {
      final response = await _dio.get('${ApiConstants.tasks}/$taskId');
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(TaskModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> removeAssignee(String taskId, String userId) async {
    try {
      await _dio.delete('${ApiConstants.tasks}/$taskId/assignees/$userId');
      return const ApiSuccess(null);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
