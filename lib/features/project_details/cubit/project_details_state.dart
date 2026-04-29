import 'package:equatable/equatable.dart';
import '../../../../core/models/project_model.dart';

sealed class ProjectDetailsState extends Equatable {
  const ProjectDetailsState();
  @override List<Object?> get props => [];
}
final class ProjectDetailsInitial extends ProjectDetailsState { const ProjectDetailsInitial(); }
final class ProjectDetailsLoading extends ProjectDetailsState { const ProjectDetailsLoading(); }
final class ProjectDetailsSuccess extends ProjectDetailsState {
  final ProjectModel project;
  const ProjectDetailsSuccess(this.project);
  @override List<Object?> get props => [project];
}
final class ProjectDetailsFailure extends ProjectDetailsState {
  final String message;
  const ProjectDetailsFailure(this.message);
  @override List<Object?> get props => [message];
}
