import '../../../../core/models/user_model.dart';

sealed class EditProfileState {
  const EditProfileState();
}

class EditProfileInitial extends EditProfileState {
  const EditProfileInitial();
}

class EditProfileLoading extends EditProfileState {
  const EditProfileLoading();
}

class EditProfileSuccess extends EditProfileState {
  final UserModel user;
  const EditProfileSuccess(this.user);
}

class EditProfileFailure extends EditProfileState {
  final String message;
  const EditProfileFailure(this.message);
}
