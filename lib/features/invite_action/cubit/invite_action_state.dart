import 'package:equatable/equatable.dart';

sealed class InviteActionState extends Equatable {
  const InviteActionState();
  @override List<Object?> get props => [];
}
final class InviteActionInitial extends InviteActionState { const InviteActionInitial(); }
final class InviteActionLoading extends InviteActionState {
  final String inviteId;
  final String actionType;
  const InviteActionLoading(this.inviteId, this.actionType);
  @override List<Object?> get props => [inviteId, actionType];
}
final class InviteAccepted extends InviteActionState { const InviteAccepted(); }
final class InviteDeclined extends InviteActionState { const InviteDeclined(); }
final class InviteActionFailure extends InviteActionState {
  final String message;
  const InviteActionFailure(this.message);
  @override List<Object?> get props => [message];
}
