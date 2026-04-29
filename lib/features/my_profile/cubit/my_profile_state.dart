import 'package:equatable/equatable.dart';
import '../../../../core/models/user_model.dart';

sealed class MyProfileState extends Equatable {
  const MyProfileState();
  @override List<Object?> get props => [];
}
final class MyProfileInitial extends MyProfileState { const MyProfileInitial(); }
final class MyProfileLoading extends MyProfileState { const MyProfileLoading(); }
final class MyProfileSuccess extends MyProfileState {
  final UserModel user;
  const MyProfileSuccess(this.user);
  @override List<Object?> get props => [user];
}
final class MyProfileFailure extends MyProfileState {
  final String message;
  const MyProfileFailure(this.message);
  @override List<Object?> get props => [message];
}
