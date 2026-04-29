import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/assign_project_users_repo.dart';
import '../../workspace_members/data/repo/workspace_members_repo.dart';
import 'assign_project_users_state.dart';

class AssignProjectUsersCubit extends Cubit<AssignProjectUsersState> {
  final AssignProjectUsersRepo _repo;
  final WorkspaceMembersRepo _membersRepo;

  AssignProjectUsersCubit(this._repo, this._membersRepo)
      : super(const AssignProjectUsersInitial());

  Future<void> fetchMembers() async {
    emit(const AssignProjectUsersLoading());
    final result = await _membersRepo.getMembers();
    switch (result) {
      case ApiSuccess(:final data):
        emit(WorkspaceMembersLoaded(data));
      case ApiFailure(:final message):
        emit(AssignProjectUsersFailure(message));
    }
  }

  Future<void> assign({
    required String projectId,
    required List<String> userIds,
    required String role,
  }) async {
    emit(const AssignProjectUsersLoading());
    final result = await _repo.assign(
      projectId: projectId,
      userIds: userIds,
      role: role,
    );
    switch (result) {
      case ApiSuccess():
        emit(const AssignProjectUsersSuccess());
      case ApiFailure(:final message):
        emit(AssignProjectUsersFailure(message));
    }
  }
}
