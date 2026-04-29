import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/my_profile_repo.dart';
import 'my_profile_state.dart';

class MyProfileCubit extends Cubit<MyProfileState> {
  final MyProfileRepo _repo;
  MyProfileCubit(this._repo) : super(const MyProfileInitial());

  Future<void> load() async {
    emit(const MyProfileLoading());
    final result = await _repo.getProfile();
    switch (result) {
      case ApiSuccess(:final data):
        emit(MyProfileSuccess(data));
      case ApiFailure(:final message):
        emit(MyProfileFailure(message));
    }
  }
}
