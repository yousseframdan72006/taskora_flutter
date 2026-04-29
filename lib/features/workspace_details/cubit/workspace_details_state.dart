import 'package:equatable/equatable.dart';
import '../../../../core/models/workspace_model.dart';

sealed class WorkspaceDetailsState extends Equatable {
  const WorkspaceDetailsState();
  @override List<Object?> get props => [];
}
final class WorkspaceDetailsInitial extends WorkspaceDetailsState { const WorkspaceDetailsInitial(); }
final class WorkspaceDetailsLoading extends WorkspaceDetailsState { const WorkspaceDetailsLoading(); }
final class WorkspaceDetailsSuccess extends WorkspaceDetailsState {
  final WorkspaceModel workspace;
  const WorkspaceDetailsSuccess(this.workspace);
  @override List<Object?> get props => [workspace];
}
final class WorkspaceDetailsFailure extends WorkspaceDetailsState {
  final String message;
  const WorkspaceDetailsFailure(this.message);
  @override List<Object?> get props => [message];
}
final class WorkspaceLeftSuccess extends WorkspaceDetailsState {
  const WorkspaceLeftSuccess();
}
