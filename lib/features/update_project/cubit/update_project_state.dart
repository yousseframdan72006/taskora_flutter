import 'package:equatable/equatable.dart';
import '../../../../core/models/project_model.dart';

sealed class UpdateProjectState extends Equatable {
  const UpdateProjectState();
  @override List<Object?> get props => [];
}
final class UpdateProjectInitial extends UpdateProjectState { const UpdateProjectInitial(); }
final class UpdateProjectLoading extends UpdateProjectState { const UpdateProjectLoading(); }
final class UpdateProjectSuccess extends UpdateProjectState {
  final ProjectModel project;
  const UpdateProjectSuccess(this.project);
  @override List<Object?> get props => [project];
}
final class UpdateProjectFailure extends UpdateProjectState {
  final String message;
  const UpdateProjectFailure(this.message);
  @override List<Object?> get props => [message];
}
