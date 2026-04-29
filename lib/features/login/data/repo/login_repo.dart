import 'package:dio/dio.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class AuthResponse {
  final UserModel user;
  final String token;

  const AuthResponse({required this.user, required this.token});

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
        token: json['token']?.toString() ?? '',
      );
}

class LoginRepo {
  final Dio _dio;
  LoginRepo(this._dio);

  Future<ApiResult<AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      final auth = AuthResponse.fromJson(response.data['data'] as Map<String, dynamic>);
      return ApiSuccess(auth);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
