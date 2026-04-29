import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/assign_task_repo.dart';
import '../../workspace_members/data/repo/workspace_members_repo.dart';
import 'assign_task_state.dart';

class AssignTaskCubit extends Cubit<AssignTaskState> {
  final AssignTaskRepo _repo;
  final WorkspaceMembersRepo _membersRepo;

  AssignTaskCubit(this._repo, this._membersRepo) : super(const AssignTaskInitial());

  Future<void> fetchMembers() async {
    emit(const AssignTaskLoading());
    final result = await _membersRepo.getMembers();
    switch (result) {
      case ApiSuccess(:final data):
        emit(WorkspaceMembersLoaded(data));
      case ApiFailure(:final message):
        emit(AssignTaskFailure(message));
    }
  }

  Future<void> assign({
    required String taskId,
    required String userId,
    required String role,
  }) async {
    emit(const AssignTaskLoading());
    final result = await _repo.assign(
      taskId: taskId,
      userId: userId,
      role: role,
    );
    switch (result) {
      case ApiSuccess():
        emit(const AssignTaskSuccess());
      case ApiFailure(:final message):
        emit(AssignTaskFailure(message));
    }
  }
}
