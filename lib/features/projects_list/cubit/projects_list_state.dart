import 'package:equatable/equatable.dart';
import '../../../../core/models/project_model.dart';

sealed class ProjectsListState extends Equatable {
  const ProjectsListState();
  @override List<Object?> get props => [];
}
final class ProjectsListInitial extends ProjectsListState { const ProjectsListInitial(); }
final class ProjectsListLoading extends ProjectsListState { const ProjectsListLoading(); }
final class ProjectsListSuccess extends ProjectsListState {
  final List<ProjectModel> projects;
  const ProjectsListSuccess(this.projects);
  @override List<Object?> get props => [projects];
}
final class ProjectsListFailure extends ProjectsListState {
  final String message;
  const ProjectsListFailure(this.message);
  @override List<Object?> get props => [message];
}
