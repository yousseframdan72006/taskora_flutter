import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../routing/app_router.dart';
import '../routing/routes.dart';
import 'api_constants.dart';

class DioFactory {
  DioFactory._();

  static Dio? _dio;

  static Dio get dio {
    _dio ??= _createDio();
    return _dio!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      _AuthInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => debugPrint('[DIO] $obj'),
      ),
    ]);

    return dio;
  }

  static void updateToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  static void clearToken() {
    dio.options.headers.remove('Authorization');
  }
}

class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    final lang = prefs.getString('app_language') ?? 'en';
    
    options.headers['Accept-Language'] = lang;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      DioFactory.clearToken();
      AppRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(Routes.login, (route) => false);
    } else if (err.response?.statusCode == 403 || err.response?.statusCode == 404) {
      final data = err.response?.data;
      if (data is Map && data['message'] == 'no_workspace') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('has_workspace', false);
        await prefs.setString('user_role', 'member');
        AppRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(Routes.createWorkspace, (route) => false);
      }
    }
    handler.next(err);
  }
}
