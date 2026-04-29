import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/update_workspace_repo.dart';
import 'update_workspace_state.dart';

class UpdateWorkspaceCubit extends Cubit<UpdateWorkspaceState> {
  final UpdateWorkspaceRepo _repo;
  UpdateWorkspaceCubit(this._repo) : super(const UpdateWorkspaceInitial());

  Future<void> update(String name) async {
    emit(const UpdateWorkspaceLoading());
    final result = await _repo.update(name);
    switch (result) {
      case ApiSuccess(:final data):
        emit(UpdateWorkspaceSuccess(data));
      case ApiFailure(:final message):
        emit(UpdateWorkspaceFailure(message));
    }
  }
}
