import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class SendInviteRepo {
  final Dio _dio;
  SendInviteRepo(this._dio);

  Future<ApiResult<String>> send({
    required String email,
    required String role,
  }) async {
    try {
      await _dio.post(
        ApiConstants.invites,
        data: {'email': email, 'role': role},
      );
      return const ApiSuccess('Invitation sent successfully');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
