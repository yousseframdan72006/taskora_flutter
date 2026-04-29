import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/invites_list_repo.dart';
import 'invites_list_state.dart';

class InvitesListCubit extends Cubit<InvitesListState> {
  final InvitesListRepo _repo;
  InvitesListCubit(this._repo) : super(const InvitesListInitial());

  Future<void> load() async {
    emit(const InvitesListLoading());
    final result = await _repo.getPending();
    switch (result) {
      case ApiSuccess(:final data):
        emit(InvitesListSuccess(data));
      case ApiFailure(:final message):
        emit(InvitesListFailure(message));
    }
  }
}
