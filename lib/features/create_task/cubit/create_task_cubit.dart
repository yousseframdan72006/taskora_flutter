import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/create_task_repo.dart';
import 'create_task_state.dart';

class CreateTaskCubit extends Cubit<CreateTaskState> {
  final CreateTaskRepo _repo;
  CreateTaskCubit(this._repo) : super(const CreateTaskInitial());

  Future<void> create({
    required String title,
    required String description,
    required String status,
    required String priority,
    required String dueDate,
    required String projectId,
    required List<String> assignees,
  }) async {
    emit(const CreateTaskLoading());
    final result = await _repo.create(
      title: title,
      description: description,
      status: status,
      priority: priority,
      dueDate: dueDate,
      projectId: projectId,
      assignees: assignees,
    );
    switch (result) {
      case ApiSuccess(:final data):
        emit(CreateTaskSuccess(data));
      case ApiFailure(:final message):
        emit(CreateTaskFailure(message));
    }
  }
}
