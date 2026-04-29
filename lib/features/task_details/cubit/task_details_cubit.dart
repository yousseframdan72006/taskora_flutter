import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/task_details_repo.dart';
import 'task_details_state.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  final TaskDetailsRepo _repo;
  TaskDetailsCubit(this._repo) : super(const TaskDetailsInitial());

  Future<void> load(String taskId) async {
    emit(const TaskDetailsLoading());
    final result = await _repo.getDetails(taskId);
    switch (result) {
      case ApiSuccess(:final data):
        emit(TaskDetailsSuccess(data));
      case ApiFailure(:final message):
        emit(TaskDetailsFailure(message));
    }
  }

  Future<void> removeAssignee(String taskId, String userId) async {
    final result = await _repo.removeAssignee(taskId, userId);
    if (result is ApiSuccess) {
      load(taskId);
    }
  }
}
