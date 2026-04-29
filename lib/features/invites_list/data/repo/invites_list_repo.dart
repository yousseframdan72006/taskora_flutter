import 'package:dio/dio.dart';
import '../../../../core/models/workspace_model.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class InvitesListRepo {
  final Dio _dio;
  InvitesListRepo(this._dio);

  Future<ApiResult<List<InviteModel>>> getPending() async {
    try {
      final response = await _dio.get(ApiConstants.invitesPending);
      final raw = response.data['data'] ?? response.data;
      final list = (raw as List<dynamic>)
          .map((e) => InviteModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiSuccess(list);
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
