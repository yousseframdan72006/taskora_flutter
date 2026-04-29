import 'package:dio/dio.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class EditProfileRepo {
  final Dio _dio;
  EditProfileRepo(this._dio);

  Future<ApiResult<UserModel>> updateProfile({
    required String name,
    required String email,
    String? password,
  }) async {
    try {
      final data = {
        'name': name,
        'email': email,
        if (password != null && password.isNotEmpty) 'password': password,
      };
      
      final response = await _dio.put(ApiConstants.updateProfile, data: data);
      final responseData = response.data['data'] ?? response.data;
      final userData = responseData['user'] ?? responseData;
      return ApiSuccess(UserModel.fromJson(userData as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
