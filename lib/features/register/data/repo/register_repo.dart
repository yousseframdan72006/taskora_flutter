import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../login/data/repo/login_repo.dart';

class RegisterRepo {
  final Dio _dio;
  RegisterRepo(this._dio);

  Future<ApiResult<AuthResponse>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      final auth = AuthResponse.fromJson(response.data['data'] as Map<String, dynamic>);
      return ApiSuccess(auth);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
