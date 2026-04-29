import 'package:equatable/equatable.dart';
import '../../../../core/models/user_model.dart';

sealed class LoginState extends Equatable {
  const LoginState();
  @override
  List<Object?> get props => [];
}

final class LoginInitial extends LoginState {
  const LoginInitial();
}

final class LoginLoading extends LoginState {
  const LoginLoading();
}

final class LoginSuccess extends LoginState {
  final UserModel user;
  final bool hasWorkspace;
  const LoginSuccess(this.user, this.hasWorkspace);
  @override
  List<Object?> get props => [user, hasWorkspace];
}

final class LoginFailure extends LoginState {
  final String message;
  const LoginFailure(this.message);
  @override
  List<Object?> get props => [message];
}
