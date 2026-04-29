import 'package:equatable/equatable.dart';
import '../../../../core/models/user_model.dart';

sealed class AssignProjectUsersState extends Equatable {
  const AssignProjectUsersState();
  @override
  List<Object?> get props => [];
}

final class AssignProjectUsersInitial extends AssignProjectUsersState {
  const AssignProjectUsersInitial();
}

final class AssignProjectUsersLoading extends AssignProjectUsersState {
  const AssignProjectUsersLoading();
}

final class AssignProjectUsersSuccess extends AssignProjectUsersState {
  const AssignProjectUsersSuccess();
}

final class AssignProjectUsersFailure extends AssignProjectUsersState {
  final String message;
  const AssignProjectUsersFailure(this.message);
  @override
  List<Object?> get props => [message];
}

final class WorkspaceMembersLoaded extends AssignProjectUsersState {
  final List<UserModel> members;
  const WorkspaceMembersLoaded(this.members);
  @override
  List<Object?> get props => [members];
}
