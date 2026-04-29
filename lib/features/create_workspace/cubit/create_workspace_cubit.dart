import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/create_workspace_repo.dart';
import 'create_workspace_state.dart';

class CreateWorkspaceCubit extends Cubit<CreateWorkspaceState> {
  final CreateWorkspaceRepo _repo;
  CreateWorkspaceCubit(this._repo) : super(const CreateWorkspaceInitial());

  Future<void> create(String name) async {
    emit(const CreateWorkspaceLoading());
    final result = await _repo.create(name);
    switch (result) {
      case ApiSuccess(:final data):
        await SharedPrefHelper.saveHasWorkspace(true);
        await SharedPrefHelper.saveUserRole('owner');
        emit(CreateWorkspaceSuccess(data));
      case ApiFailure(:final message):
        emit(CreateWorkspaceFailure(message));
    }
  }
}
