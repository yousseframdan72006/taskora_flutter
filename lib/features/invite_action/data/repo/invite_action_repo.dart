import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/models/user_model.dart';

class InviteActionRepo {
  final Dio _dio;
  InviteActionRepo(this._dio);

  Future<ApiResult<UserModel>> accept(String inviteId) async {
    try {
      final response = await _dio.post('${ApiConstants.invites}/$inviteId/accept');
      return ApiSuccess(UserModel.fromJson(response.data['data']['user']));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> decline(String inviteId) async {
    try {
      await _dio.post('${ApiConstants.invites}/$inviteId/decline');
      return const ApiSuccess('Invite declined');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
