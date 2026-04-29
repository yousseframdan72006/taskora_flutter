import 'package:equatable/equatable.dart';
import '../../../../core/models/workspace_model.dart';

sealed class UpdateWorkspaceState extends Equatable {
  const UpdateWorkspaceState();
  @override List<Object?> get props => [];
}
final class UpdateWorkspaceInitial extends UpdateWorkspaceState { const UpdateWorkspaceInitial(); }
final class UpdateWorkspaceLoading extends UpdateWorkspaceState { const UpdateWorkspaceLoading(); }
final class UpdateWorkspaceSuccess extends UpdateWorkspaceState {
  final WorkspaceModel workspace;
  const UpdateWorkspaceSuccess(this.workspace);
  @override List<Object?> get props => [workspace];
}
final class UpdateWorkspaceFailure extends UpdateWorkspaceState {
  final String message;
  const UpdateWorkspaceFailure(this.message);
  @override List<Object?> get props => [message];
}
