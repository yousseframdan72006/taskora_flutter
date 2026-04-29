import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/models/task_model.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/tasks_list_repo.dart';
import 'tasks_list_state.dart';

class TasksListCubit extends Cubit<TasksListState> {
  final TasksListRepo _repo;
  TasksListCubit(this._repo) : super(const TasksListInitial());

  Future<void> load({String? projectId, bool forceRefresh = false}) async {
    if (!forceRefresh && state is TasksListSuccess) return;
    if (state is! TasksListSuccess) {
      emit(const TasksListLoading());
    }
    final result = await _repo.getAll(projectId: projectId);
    switch (result) {
      case ApiSuccess(:final data):
        emit(TasksListSuccess(data));
      case ApiFailure(:final message):
        emit(TasksListFailure(message));
    }
  }

  Future<void> delete(String taskId, {String? projectId}) async {
    final result = await _repo.delete(taskId);
    if (result is ApiSuccess) {
      load(projectId: projectId, forceRefresh: true);
    }
  }

  void addTask(TaskModel task) {
    if (state is TasksListSuccess) {
      final current = (state as TasksListSuccess).tasks;
      emit(TasksListSuccess([task, ...current]));
    }
  }
}
