import 'package:dio/dio.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class TasksListRepo {
  final Dio _dio;
  TasksListRepo(this._dio);

  Future<ApiResult<List<TaskModel>>> getAll({String? projectId}) async {
    try {
      final response = await _dio.get(
        ApiConstants.tasks,
        queryParameters: projectId != null ? {'project_id': projectId} : null,
      );
      final raw = response.data['data'] ?? response.data;
      final list = (raw as List<dynamic>)
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiSuccess(list);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> delete(String taskId) async {
    try {
      await _dio.delete('${ApiConstants.tasks}/$taskId');
      return const ApiSuccess('Task deleted successfully');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
