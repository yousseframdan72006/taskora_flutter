import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/workspace_dashboard_repo.dart';
import 'workspace_dashboard_state.dart';
import '../../../../core/helpers/shared_pref_helper.dart';

class WorkspaceDashboardCubit extends Cubit<WorkspaceDashboardState> {
  final WorkspaceDashboardRepo _repo;
  WorkspaceDashboardCubit(this._repo) : super(const WorkspaceDashboardInitial());

  Future<void> load({bool forceRefresh = false}) async {
    // Always show loading on first load; on subsequent calls do a silent
    // background refresh so the unread-badge updates immediately.
    if (state is! WorkspaceDashboardSuccess) {
      emit(const WorkspaceDashboardLoading());
    }
    final result = await _repo.getDashboard();
    switch (result) {
      case ApiSuccess(:final data):
        if (data.role != null) {
          await SharedPrefHelper.saveUserRole(data.role!);
        }
        emit(WorkspaceDashboardSuccess(data));
      case ApiFailure(:final message):
        if (message == 'no_workspace') {
          await SharedPrefHelper.saveHasWorkspace(false);
          await SharedPrefHelper.saveUserRole('member');
          emit(const WorkspaceDashboardNoWorkspace());
        } else if (state is! WorkspaceDashboardSuccess) {
          // Don't overwrite existing success data with an error on background refresh
          emit(WorkspaceDashboardFailure(message));
        }
    }
  }
}
