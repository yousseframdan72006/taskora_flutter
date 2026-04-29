import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../data/repo/workspace_details_repo.dart';
import 'workspace_details_state.dart';

class WorkspaceDetailsCubit extends Cubit<WorkspaceDetailsState> {
  final WorkspaceDetailsRepo _repo;
  WorkspaceDetailsCubit(this._repo) : super(const WorkspaceDetailsInitial());

  Future<void> load() async {
    emit(const WorkspaceDetailsLoading());
    final result = await _repo.getDetails();
    switch (result) {
      case ApiSuccess(:final data):
        emit(WorkspaceDetailsSuccess(data));
      case ApiFailure(:final message):
        emit(WorkspaceDetailsFailure(message));
    }
  }

  Future<void> removeMember(String userId) async {
    final result = await _repo.removeMember(userId);
    if (result is ApiSuccess) {
      load();
    }
  }

  Future<void> updateRole(String userId, String role) async {
    final result = await _repo.updateRole(userId, role);
    if (result is ApiSuccess) {
      load();
    }
  }

  Future<void> leaveWorkspace() async {
    final result = await _repo.leaveWorkspace();
    if (result is ApiSuccess) {
      await SharedPrefHelper.saveHasWorkspace(false);
      await SharedPrefHelper.saveUserRole('member');
      emit(const WorkspaceLeftSuccess());
    } else if (result is ApiFailure) {
      emit(WorkspaceDetailsFailure(result.message));
    }
  }
}
