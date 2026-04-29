import 'package:equatable/equatable.dart';
import '../../../../core/models/project_model.dart';

sealed class CreateProjectState extends Equatable {
  const CreateProjectState();
  @override List<Object?> get props => [];
}
final class CreateProjectInitial extends CreateProjectState { const CreateProjectInitial(); }
final class CreateProjectLoading extends CreateProjectState { const CreateProjectLoading(); }
final class CreateProjectSuccess extends CreateProjectState {
  final ProjectModel project;
  const CreateProjectSuccess(this.project);
  @override List<Object?> get props => [project];
}
final class CreateProjectFailure extends CreateProjectState {
  final String message;
  const CreateProjectFailure(this.message);
  @override List<Object?> get props => [message];
}
