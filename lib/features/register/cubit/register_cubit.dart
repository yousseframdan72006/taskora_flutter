import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/register_repo.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepo _repo;
  RegisterCubit(this._repo) : super(const RegisterInitial());

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const RegisterLoading());
    final result = await _repo.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
    switch (result) {
      case ApiSuccess(:final data):
        await SharedPrefHelper.saveToken(data.token);
        await SharedPrefHelper.saveUserId(data.user.id);
        await SharedPrefHelper.saveUserName(data.user.name);
        await SharedPrefHelper.saveHasWorkspace(false);
        emit(RegisterSuccess(data.user));
      case ApiFailure(:final message):
        emit(RegisterFailure(message));
    }
  }
}
