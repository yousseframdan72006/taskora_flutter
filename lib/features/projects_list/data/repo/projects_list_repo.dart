import 'package:dio/dio.dart';
import '../../../../core/models/project_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class ProjectsListRepo {
  final Dio _dio;
  ProjectsListRepo(this._dio);

  Future<ApiResult<List<ProjectModel>>> getAll() async {
    try {
      final response = await _dio.get(ApiConstants.projects);
      final raw = response.data['data'] ?? response.data;
      final list = (raw as List<dynamic>)
          .map((e) => ProjectModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiSuccess(list);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> delete(String projectId) async {
    try {
      await _dio.delete('${ApiConstants.projects}/$projectId');
      return const ApiSuccess('Project deleted');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
