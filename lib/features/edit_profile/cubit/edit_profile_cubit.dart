import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../data/repo/edit_profile_repo.dart';
import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  final EditProfileRepo _repo;
  EditProfileCubit(this._repo) : super(const EditProfileInitial());

  Future<void> update({
    required String name,
    required String email,
    String? password,
  }) async {
    emit(const EditProfileLoading());
    final result = await _repo.updateProfile(
      name: name,
      email: email,
      password: password,
    );
    
    switch (result) {
      case ApiSuccess(:final data):
        await SharedPrefHelper.saveUserName(data.name);
        emit(EditProfileSuccess(data));
      case ApiFailure(:final message):
        emit(EditProfileFailure(message));
    }
  }
}
