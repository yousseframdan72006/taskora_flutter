import 'package:dio/dio.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class CreateTaskRepo {
  final Dio _dio;
  CreateTaskRepo(this._dio);

  Future<ApiResult<TaskModel>> create({
    required String title,
    required String description,
    required String status,
    required String priority,
    required String dueDate,
    required String projectId,
    required List<String> assignees,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.tasks,
        data: {
          'title': title,
          'description': description,
          'status': status,
          'priority': priority,
          'due_date': dueDate,
          'project_id': projectId,
          if (assignees.isNotEmpty) 'assignees': assignees,
        },
      );
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(TaskModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
