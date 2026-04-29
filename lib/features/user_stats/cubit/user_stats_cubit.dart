import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/user_stats_repo.dart';
import 'user_stats_state.dart';

class UserStatsCubit extends Cubit<UserStatsState> {
  final UserStatsRepo _repo;
  UserStatsCubit(this._repo) : super(const UserStatsInitial());

  Future<void> load(String userId) async {
    emit(const UserStatsLoading());
    final result = await _repo.getStats(userId);
    switch (result) {
      case ApiSuccess(:final data):
        emit(UserStatsSuccess(data));
      case ApiFailure(:final message):
        emit(UserStatsFailure(message));
    }
  }
}
