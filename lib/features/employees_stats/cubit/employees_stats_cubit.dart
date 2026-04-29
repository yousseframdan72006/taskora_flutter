import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/employees_stats_repo.dart';
import 'employees_stats_state.dart';

class EmployeesStatsCubit extends Cubit<EmployeesStatsState> {
  final EmployeesStatsRepo _repo;
  EmployeesStatsCubit(this._repo) : super(const EmployeesStatsInitial());

  Future<void> load() async {
    emit(const EmployeesStatsLoading());
    final result = await _repo.getStats();
    switch (result) {
      case ApiSuccess(:final data):
        emit(EmployeesStatsSuccess(data));
      case ApiFailure(:final message):
        emit(EmployeesStatsFailure(message));
    }
  }
}
