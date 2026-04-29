import 'package:equatable/equatable.dart';
import '../../../../core/models/workspace_model.dart';

sealed class CreateWorkspaceState extends Equatable {
  const CreateWorkspaceState();
  @override
  List<Object?> get props => [];
}
final class CreateWorkspaceInitial extends CreateWorkspaceState { const CreateWorkspaceInitial(); }
final class CreateWorkspaceLoading extends CreateWorkspaceState { const CreateWorkspaceLoading(); }
final class CreateWorkspaceSuccess extends CreateWorkspaceState {
  final WorkspaceModel workspace;
  const CreateWorkspaceSuccess(this.workspace);
  @override List<Object?> get props => [workspace];
}
final class CreateWorkspaceFailure extends CreateWorkspaceState {
  final String message;
  const CreateWorkspaceFailure(this.message);
  @override List<Object?> get props => [message];
}
