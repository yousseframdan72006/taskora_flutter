import 'package:equatable/equatable.dart';

sealed class SendInviteState extends Equatable {
  const SendInviteState();
  @override List<Object?> get props => [];
}
final class SendInviteInitial extends SendInviteState { const SendInviteInitial(); }
final class SendInviteLoading extends SendInviteState { const SendInviteLoading(); }
final class SendInviteSuccess extends SendInviteState { const SendInviteSuccess(); }
final class SendInviteFailure extends SendInviteState {
  final String message;
  const SendInviteFailure(this.message);
  @override List<Object?> get props => [message];
}
