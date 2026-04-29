import 'package:dio/dio.dart';
import '../../../../core/models/workspace_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/helpers/shared_pref_helper.dart';

class CreateWorkspaceRepo {
  final Dio _dio;
  CreateWorkspaceRepo(this._dio);

  Future<ApiResult<WorkspaceModel>> create(String name) async {
    try {
      final response = await _dio.post(
        ApiConstants.workspaces,
        data: {'name': name},
      );
      final data = response.data['data'] ?? response.data;
      final workspaceJson = data['workspace'] as Map<String, dynamic>? ?? data;
      final userJson = data['user'] as Map<String, dynamic>?;

      if (userJson != null && userJson['role'] != null) {
        await SharedPrefHelper.saveUserRole(userJson['role'].toString());
      } else {
        await SharedPrefHelper.saveUserRole('admin'); // Fallback since creator is admin
      }

      return ApiSuccess(WorkspaceModel.fromJson(workspaceJson));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
