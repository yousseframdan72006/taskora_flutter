import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/project_details_repo.dart';
import 'project_details_state.dart';

class ProjectDetailsCubit extends Cubit<ProjectDetailsState> {
  final ProjectDetailsRepo _repo;
  ProjectDetailsCubit(this._repo) : super(const ProjectDetailsInitial());

  Future<void> load(String projectId) async {
    emit(const ProjectDetailsLoading());
    final result = await _repo.getDetails(projectId);
    switch (result) {
      case ApiSuccess(:final data):
        emit(ProjectDetailsSuccess(data));
      case ApiFailure(:final message):
        emit(ProjectDetailsFailure(message));
    }
  }

  Future<void> removeMember(String projectId, String userId) async {
    final result = await _repo.removeMember(projectId, userId);
    if (result is ApiSuccess) {
      load(projectId);
    }
  }
}
