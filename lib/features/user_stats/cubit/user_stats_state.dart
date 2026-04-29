import 'package:equatable/equatable.dart';

sealed class UserStatsState extends Equatable {
  const UserStatsState();
  @override List<Object?> get props => [];
}
final class UserStatsInitial extends UserStatsState { const UserStatsInitial(); }
final class UserStatsLoading extends UserStatsState { const UserStatsLoading(); }
final class UserStatsSuccess extends UserStatsState {
  final Map<String, dynamic> stats;
  const UserStatsSuccess(this.stats);
  @override List<Object?> get props => [stats];
}
final class UserStatsFailure extends UserStatsState {
  final String message;
  const UserStatsFailure(this.message);
  @override List<Object?> get props => [message];
}
