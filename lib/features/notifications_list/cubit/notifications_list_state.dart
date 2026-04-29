import 'package:equatable/equatable.dart';
import '../../../../core/models/notification_model.dart';

sealed class NotificationsListState extends Equatable {
  const NotificationsListState();
  @override List<Object?> get props => [];
}
final class NotificationsListInitial extends NotificationsListState { const NotificationsListInitial(); }
final class NotificationsListLoading extends NotificationsListState { const NotificationsListLoading(); }
final class NotificationsListSuccess extends NotificationsListState {
  final List<NotificationModel> notifications;
  const NotificationsListSuccess(this.notifications);
  @override List<Object?> get props => [notifications];
}
final class NotificationsListFailure extends NotificationsListState {
  final String message;
  const NotificationsListFailure(this.message);
  @override List<Object?> get props => [message];
}
