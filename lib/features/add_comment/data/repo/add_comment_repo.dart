import 'package:dio/dio.dart';
import '../../../../core/models/comment_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class AddCommentRepo {
  final Dio _dio;
  AddCommentRepo(this._dio);

  Future<ApiResult<CommentModel>> add({
    required String taskId,
    required String content,
  }) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.tasks}/$taskId/comments',
        data: {'content': content},
      );
      final data = response.data['data'] ?? response.data;
      return ApiSuccess(CommentModel.fromJson(data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
