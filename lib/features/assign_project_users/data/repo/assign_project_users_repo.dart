import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class AssignProjectUsersRepo {
  final Dio _dio;
  AssignProjectUsersRepo(this._dio);

  Future<ApiResult<String>> assign({
    required String projectId,
    required List<String> userIds,
    required String role,
  }) async {
    try {
      await _dio.post(
        '${ApiConstants.projects}/$projectId/assign',
        data: {'user_ids': userIds, 'role': role},
      );
      return const ApiSuccess('Users assigned successfully');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
