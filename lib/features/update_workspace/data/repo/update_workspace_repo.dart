import 'package:dio/dio.dart';
import '../../../../core/models/workspace_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class UpdateWorkspaceRepo {
  final Dio _dio;
  UpdateWorkspaceRepo(this._dio);

  Future<ApiResult<WorkspaceModel>> update(String name) async {
    try {
      final response = await _dio.put(
        ApiConstants.workspaceUpdate,
        data: {'name': name},
      );
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(WorkspaceModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
