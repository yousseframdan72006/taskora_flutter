import 'package:dio/dio.dart';
import '../../../../core/models/project_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class CreateProjectRepo {
  final Dio _dio;
  CreateProjectRepo(this._dio);

  Future<ApiResult<ProjectModel>> create({
    required String name,
    required String description,
    required String dueDate,
  }) async {
    try {
      final response = await _dio.post(ApiConstants.projects, data: {
        'name': name,
        'description': description,
        'due_date': dueDate,
      });
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(ProjectModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
