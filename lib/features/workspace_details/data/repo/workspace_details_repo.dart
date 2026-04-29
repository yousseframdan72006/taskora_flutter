import 'package:dio/dio.dart';
import '../../../../core/models/workspace_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class WorkspaceDetailsRepo {
  final Dio _dio;
  WorkspaceDetailsRepo(this._dio);

  Future<ApiResult<WorkspaceModel>> getDetails() async {
    try {
      final response = await _dio.get(ApiConstants.workspaceDetails);
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(WorkspaceModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> removeMember(String userId) async {
    try {
      await _dio.delete('${ApiConstants.workspaces}/members/$userId');
      return const ApiSuccess(null);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> updateRole(String userId, String role) async {
    try {
      await _dio.put(
        '${ApiConstants.workspaces}/members/$userId/role',
        data: {'role': role},
      );
      return const ApiSuccess(null);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> leaveWorkspace() async {
    try {
      await _dio.post('${ApiConstants.workspaces}/leave');
      return const ApiSuccess(null);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
