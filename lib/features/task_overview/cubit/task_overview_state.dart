import 'package:equatable/equatable.dart';

sealed class TaskOverviewState extends Equatable {
  const TaskOverviewState();
  @override List<Object?> get props => [];
}
final class TaskOverviewInitial extends TaskOverviewState { const TaskOverviewInitial(); }
final class TaskOverviewLoading extends TaskOverviewState { const TaskOverviewLoading(); }
final class TaskOverviewSuccess extends TaskOverviewState {
  final Map<String, dynamic> data;
  const TaskOverviewSuccess(this.data);
  @override List<Object?> get props => [data];
}
final class TaskOverviewFailure extends TaskOverviewState {
  final String message;
  const TaskOverviewFailure(this.message);
  @override List<Object?> get props => [message];
}
