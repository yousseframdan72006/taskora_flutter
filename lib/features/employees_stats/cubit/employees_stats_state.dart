import 'package:equatable/equatable.dart';

sealed class EmployeesStatsState extends Equatable {
  const EmployeesStatsState();
  @override List<Object?> get props => [];
}
final class EmployeesStatsInitial extends EmployeesStatsState { const EmployeesStatsInitial(); }
final class EmployeesStatsLoading extends EmployeesStatsState { const EmployeesStatsLoading(); }
final class EmployeesStatsSuccess extends EmployeesStatsState {
  final List<dynamic> stats;
  const EmployeesStatsSuccess(this.stats);
  @override List<Object?> get props => [stats];
}
final class EmployeesStatsFailure extends EmployeesStatsState {
  final String message;
  const EmployeesStatsFailure(this.message);
  @override List<Object?> get props => [message];
}
