import 'package:dio/dio.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class MyProfileRepo {
  final Dio _dio;
  MyProfileRepo(this._dio);

  Future<ApiResult<UserModel>> getProfile() async {
    try {
      final response = await _dio.get(ApiConstants.myProfile);
      final data = response.data['data'] ?? response.data;
      final userData = data['user'] ?? data;
      return ApiSuccess(UserModel.fromJson(userData as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (_) {
      // Ignore network errors during logout to ensure local data is cleared
    }
  }
}
