import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/task_overview_repo.dart';
import 'task_overview_state.dart';

class TaskOverviewCubit extends Cubit<TaskOverviewState> {
  final TaskOverviewRepo _repo;
  TaskOverviewCubit(this._repo) : super(const TaskOverviewInitial());

  Future<void> load() async {
    emit(const TaskOverviewLoading());
    final result = await _repo.getOverview();
    switch (result) {
      case ApiSuccess(:final data):
        emit(TaskOverviewSuccess(data));
      case ApiFailure(:final message):
        emit(TaskOverviewFailure(message));
    }
  }
}
