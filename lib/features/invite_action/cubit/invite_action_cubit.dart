import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/invite_action_repo.dart';
import 'invite_action_state.dart';

class InviteActionCubit extends Cubit<InviteActionState> {
  final InviteActionRepo _repo;
  InviteActionCubit(this._repo) : super(const InviteActionInitial());

  Future<void> accept(String inviteId) async {
    emit(InviteActionLoading(inviteId, 'accept'));
    final result = await _repo.accept(inviteId);
    switch (result) {
      case ApiSuccess(:final data):
        await SharedPrefHelper.saveHasWorkspace(true);
        await SharedPrefHelper.saveUserRole(data.role ?? 'member');
        emit(const InviteAccepted());
      case ApiFailure(:final message):
        emit(InviteActionFailure(message));
    }
  }

  Future<void> decline(String inviteId) async {
    emit(InviteActionLoading(inviteId, 'decline'));
    final result = await _repo.decline(inviteId);
    switch (result) {
      case ApiSuccess():
        emit(const InviteDeclined());
      case ApiFailure(:final message):
        emit(InviteActionFailure(message));
    }
  }
}
