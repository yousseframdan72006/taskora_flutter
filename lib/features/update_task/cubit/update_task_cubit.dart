import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/update_task_repo.dart';
import 'update_task_state.dart';

class UpdateTaskCubit extends Cubit<UpdateTaskState> {
  final UpdateTaskRepo _repo;
  UpdateTaskCubit(this._repo) : super(const UpdateTaskInitial());

  Future<void> update(
    String taskId, {
    String? title,
    String? description,
    String? status,
    String? priority,
    String? dueDate,
  }) async {
    emit(const UpdateTaskLoading());
    final result = await _repo.update(
      taskId,
      title: title,
      description: description,
      status: status,
      priority: priority,
      dueDate: dueDate,
    );
    switch (result) {
      case ApiSuccess(:final data):
        emit(UpdateTaskSuccess(data));
      case ApiFailure(:final message):
        emit(UpdateTaskFailure(message));
    }
  }
}
