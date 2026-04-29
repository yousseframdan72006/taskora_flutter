import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class AssignTaskRepo {
  final Dio _dio;
  AssignTaskRepo(this._dio);

  Future<ApiResult<String>> assign({
    required String taskId,
    required String userId,
    required String role,
  }) async {
    try {
      await _dio.post(
        '${ApiConstants.tasks}/$taskId/assign',
        data: {
          'user_id': userId,
          'role': role,
        },
      );
      return const ApiSuccess('User assigned to task successfully');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
