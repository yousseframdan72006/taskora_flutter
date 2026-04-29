import 'package:equatable/equatable.dart';
import '../../../../core/models/task_model.dart';

sealed class UpdateTaskState extends Equatable {
  const UpdateTaskState();
  @override List<Object?> get props => [];
}
final class UpdateTaskInitial extends UpdateTaskState { const UpdateTaskInitial(); }
final class UpdateTaskLoading extends UpdateTaskState { const UpdateTaskLoading(); }
final class UpdateTaskSuccess extends UpdateTaskState {
  final TaskModel task;
  const UpdateTaskSuccess(this.task);
  @override List<Object?> get props => [task];
}
final class UpdateTaskFailure extends UpdateTaskState {
  final String message;
  const UpdateTaskFailure(this.message);
  @override List<Object?> get props => [message];
}
