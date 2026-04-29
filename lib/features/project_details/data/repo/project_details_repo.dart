import 'package:dio/dio.dart';
import '../../../../core/models/project_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class ProjectDetailsRepo {
  final Dio _dio;
  ProjectDetailsRepo(this._dio);

  Future<ApiResult<ProjectModel>> getDetails(String projectId) async {
    try {
      final response =
          await _dio.get('${ApiConstants.projects}/$projectId');
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(ProjectModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> removeMember(String projectId, String userId) async {
    try {
      await _dio.delete('${ApiConstants.projects}/$projectId/members/$userId');
      return const ApiSuccess(null);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
