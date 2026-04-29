import 'package:equatable/equatable.dart';
import '../../../../core/models/task_model.dart';

sealed class CreateTaskState extends Equatable {
  const CreateTaskState();
  @override List<Object?> get props => [];
}
final class CreateTaskInitial extends CreateTaskState { const CreateTaskInitial(); }
final class CreateTaskLoading extends CreateTaskState { const CreateTaskLoading(); }
final class CreateTaskSuccess extends CreateTaskState {
  final TaskModel task;
  const CreateTaskSuccess(this.task);
  @override List<Object?> get props => [task];
}
final class CreateTaskFailure extends CreateTaskState {
  final String message;
  const CreateTaskFailure(this.message);
  @override List<Object?> get props => [message];
}
