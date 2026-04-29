import 'package:dio/dio.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class UpdateTaskRepo {
  final Dio _dio;
  UpdateTaskRepo(this._dio);

  Future<ApiResult<TaskModel>> update(
    String taskId, {
    String? title,
    String? description,
    String? status,
    String? priority,
    String? dueDate,
    String? reportText,
    String? reportFileUrl,
  }) async {
    try {
      final response = await _dio.put(
        '${ApiConstants.tasks}/$taskId',
        data: {
          if (title != null) 'title': title,
          if (description != null) 'description': description,
          if (status != null) 'status': status,
          if (priority != null) 'priority': priority,
          if (dueDate != null) 'due_date': dueDate,
          if (reportText != null) 'report_text': reportText,
          if (reportFileUrl != null) 'report_file_url': reportFileUrl,
        },
      );
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(TaskModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
