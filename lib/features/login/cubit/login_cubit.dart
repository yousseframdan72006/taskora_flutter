import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/services/push_notifications_service.dart';
import '../data/repo/login_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _repo;
  LoginCubit(this._repo) : super(const LoginInitial());

  Future<void> login(String email, String password) async {
    emit(const LoginLoading());
    final result = await _repo.login(email: email, password: password);
    switch (result) {
      case ApiSuccess(:final data):
        await SharedPrefHelper.saveToken(data.token);
        await SharedPrefHelper.saveUserId(data.user.id);
        await SharedPrefHelper.saveUserName(data.user.name);
        await SharedPrefHelper.saveUserRole(data.user.role ?? 'member');
        await SharedPrefHelper.saveHasWorkspace(data.user.hasWorkspace);
        // Register FCM device token with backend
        await PushNotificationsService.registerDeviceToken();
        emit(LoginSuccess(data.user, data.user.hasWorkspace));
      case ApiFailure(:final message):
        emit(LoginFailure(message));
    }
  }
}
