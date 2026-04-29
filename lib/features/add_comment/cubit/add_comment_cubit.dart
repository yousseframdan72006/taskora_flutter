import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/add_comment_repo.dart';
import 'add_comment_state.dart';

class AddCommentCubit extends Cubit<AddCommentState> {
  final AddCommentRepo _repo;
  AddCommentCubit(this._repo) : super(const AddCommentInitial());

  Future<void> add(String taskId, String content) async {
    emit(const AddCommentLoading());
    final result = await _repo.add(taskId: taskId, content: content);
    switch (result) {
      case ApiSuccess(:final data):
        emit(AddCommentSuccess(data));
      case ApiFailure(:final message):
        emit(AddCommentFailure(message));
    }
  }
}
