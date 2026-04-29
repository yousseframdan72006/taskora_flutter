import 'package:dio/dio.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class WorkspaceMembersRepo {
  final Dio _dio;
  WorkspaceMembersRepo(this._dio);

  Future<ApiResult<List<UserModel>>> getMembers() async {
    try {
      final response = await _dio.get(ApiConstants.workspaceMembers);
      final raw = response.data['data'] ?? response.data;
      final list = (raw as List<dynamic>)
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiSuccess(list);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
