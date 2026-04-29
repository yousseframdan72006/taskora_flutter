import 'package:dio/dio.dart';
import '../../../../core/models/project_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class UpdateProjectRepo {
  final Dio _dio;
  UpdateProjectRepo(this._dio);

  Future<ApiResult<ProjectModel>> update(
    String projectId, {
    String? name,
    String? description,
    String? dueDate,
  }) async {
    try {
      final response = await _dio.put(
        '${ApiConstants.projects}/$projectId',
        data: {
          if (name != null) 'name': name,
          if (description != null) 'description': description,
          if (dueDate != null) 'due_date': dueDate,
        },
      );
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(ProjectModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
