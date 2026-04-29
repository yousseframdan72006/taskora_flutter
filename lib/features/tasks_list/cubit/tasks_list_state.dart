import 'package:equatable/equatable.dart';
import '../../../../core/models/task_model.dart';

sealed class TasksListState extends Equatable {
  const TasksListState();
  @override List<Object?> get props => [];
}
final class TasksListInitial extends TasksListState { const TasksListInitial(); }
final class TasksListLoading extends TasksListState { const TasksListLoading(); }
final class TasksListSuccess extends TasksListState {
  final List<TaskModel> tasks;
  const TasksListSuccess(this.tasks);
  @override List<Object?> get props => [tasks];
}
final class TasksListFailure extends TasksListState {
  final String message;
  const TasksListFailure(this.message);
  @override List<Object?> get props => [message];
}
