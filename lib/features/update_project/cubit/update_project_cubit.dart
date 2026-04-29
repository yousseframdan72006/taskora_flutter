import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/update_project_repo.dart';
import 'update_project_state.dart';

class UpdateProjectCubit extends Cubit<UpdateProjectState> {
  final UpdateProjectRepo _repo;
  UpdateProjectCubit(this._repo) : super(const UpdateProjectInitial());

  Future<void> update(
    String projectId, {
    String? name,
    String? description,
    String? dueDate,
  }) async {
    emit(const UpdateProjectLoading());
    final result = await _repo.update(
      projectId,
      name: name,
      description: description,
      dueDate: dueDate,
    );
    switch (result) {
      case ApiSuccess(:final data):
        emit(UpdateProjectSuccess(data));
      case ApiFailure(:final message):
        emit(UpdateProjectFailure(message));
    }
  }
}
