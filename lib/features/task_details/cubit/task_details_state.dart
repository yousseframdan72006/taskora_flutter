import 'package:equatable/equatable.dart';
import '../../../../core/models/task_model.dart';

sealed class TaskDetailsState extends Equatable {
  const TaskDetailsState();
  @override List<Object?> get props => [];
}
final class TaskDetailsInitial extends TaskDetailsState { const TaskDetailsInitial(); }
final class TaskDetailsLoading extends TaskDetailsState { const TaskDetailsLoading(); }
final class TaskDetailsSuccess extends TaskDetailsState {
  final TaskModel task;
  const TaskDetailsSuccess(this.task);
  @override List<Object?> get props => [task];
}
final class TaskDetailsFailure extends TaskDetailsState {
  final String message;
  const TaskDetailsFailure(this.message);
  @override List<Object?> get props => [message];
}
