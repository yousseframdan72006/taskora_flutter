import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/models/project_model.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/projects_list_repo.dart';
import 'projects_list_state.dart';

class ProjectsListCubit extends Cubit<ProjectsListState> {
  final ProjectsListRepo _repo;
  ProjectsListCubit(this._repo) : super(const ProjectsListInitial());

  Future<void> load({bool forceRefresh = false}) async {
    if (!forceRefresh && state is ProjectsListSuccess) return;
    if (state is! ProjectsListSuccess) {
      emit(const ProjectsListLoading());
    }
    final result = await _repo.getAll();
    switch (result) {
      case ApiSuccess(:final data):
        emit(ProjectsListSuccess(data));
      case ApiFailure(:final message):
        emit(ProjectsListFailure(message));
    }
  }

  Future<void> delete(String projectId) async {
    final result = await _repo.delete(projectId);
    if (result is ApiSuccess) {
      load(forceRefresh: true);
    }
  }

  void addProject(ProjectModel project) {
    if (state is ProjectsListSuccess) {
      final current = (state as ProjectsListSuccess).projects;
      emit(ProjectsListSuccess([project, ...current]));
    }
  }
}
