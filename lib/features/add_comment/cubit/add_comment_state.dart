import 'package:equatable/equatable.dart';
import '../../../../core/models/comment_model.dart';

sealed class AddCommentState extends Equatable {
  const AddCommentState();
  @override List<Object?> get props => [];
}
final class AddCommentInitial extends AddCommentState { const AddCommentInitial(); }
final class AddCommentLoading extends AddCommentState { const AddCommentLoading(); }
final class AddCommentSuccess extends AddCommentState {
  final CommentModel comment;
  const AddCommentSuccess(this.comment);
  @override List<Object?> get props => [comment];
}
final class AddCommentFailure extends AddCommentState {
  final String message;
  const AddCommentFailure(this.message);
  @override List<Object?> get props => [message];
}
