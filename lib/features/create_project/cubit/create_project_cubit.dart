import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/create_project_repo.dart';
import 'create_project_state.dart';

class CreateProjectCubit extends Cubit<CreateProjectState> {
  final CreateProjectRepo _repo;
  CreateProjectCubit(this._repo) : super(const CreateProjectInitial());

  Future<void> create({
    required String name,
    required String description,
    required String dueDate,
  }) async {
    emit(const CreateProjectLoading());
    final result = await _repo.create(
      name: name,
      description: description,
      dueDate: dueDate,
    );
    switch (result) {
      case ApiSuccess(:final data):
        emit(CreateProjectSuccess(data));
      case ApiFailure(:final message):
        emit(CreateProjectFailure(message));
    }
  }
}
