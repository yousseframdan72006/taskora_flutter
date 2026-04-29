import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/send_invite_repo.dart';
import 'send_invite_state.dart';

class SendInviteCubit extends Cubit<SendInviteState> {
  final SendInviteRepo _repo;
  SendInviteCubit(this._repo) : super(const SendInviteInitial());

  Future<void> send(String email, String role) async {
    emit(const SendInviteLoading());
    final result = await _repo.send(email: email, role: role);
    switch (result) {
      case ApiSuccess():
        emit(const SendInviteSuccess());
      case ApiFailure(:final message):
        emit(SendInviteFailure(message));
    }
  }
}
