import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class ForgotPasswordRepo {
  final Dio _dio;
  ForgotPasswordRepo(this._dio);

  /// Step 1 – Send 6-digit OTP to the given email
  Future<ApiResult<String>> sendOtp(String email) async {
    try {
      final response = await _dio.post(
        ApiConstants.forgotPassword,
        data: {'email': email},
      );
      return ApiSuccess(response.data['message'] as String? ?? 'OTP sent');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  /// Step 2 – Verify the submitted OTP
  Future<ApiResult<String>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.verifyOtp,
        data: {'email': email, 'otp': otp},
      );
      return ApiSuccess(response.data['message'] as String? ?? 'OTP verified');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }

  /// Step 3 – Reset the password after successful OTP verification
  Future<ApiResult<String>> resetPassword({
    required String email,
    required String otp,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.resetPassword,
        data: {
          'email': email,
          'otp': otp,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      return ApiSuccess(
          response.data['message'] as String? ?? 'Password reset');
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
