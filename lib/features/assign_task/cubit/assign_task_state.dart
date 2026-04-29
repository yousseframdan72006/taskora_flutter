import 'package:equatable/equatable.dart';
import '../../../../core/models/user_model.dart';

sealed class AssignTaskState extends Equatable {
  const AssignTaskState();
  @override
  List<Object?> get props => [];
}

final class AssignTaskInitial extends AssignTaskState {
  const AssignTaskInitial();
}

final class AssignTaskLoading extends AssignTaskState {
  const AssignTaskLoading();
}

final class AssignTaskSuccess extends AssignTaskState {
  const AssignTaskSuccess();
}

final class AssignTaskFailure extends AssignTaskState {
  final String message;
  const AssignTaskFailure(this.message);
  @override
  List<Object?> get props => [message];
}

final class WorkspaceMembersLoaded extends AssignTaskState {
  final List<UserModel> members;
  const WorkspaceMembersLoaded(this.members);
  @override
  List<Object?> get props => [members];
}
