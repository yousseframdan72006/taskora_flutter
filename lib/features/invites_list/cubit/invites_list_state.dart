import 'package:equatable/equatable.dart';
import '../../../../core/models/workspace_model.dart';

sealed class InvitesListState extends Equatable {
  const InvitesListState();
  @override List<Object?> get props => [];
}
final class InvitesListInitial extends InvitesListState { const InvitesListInitial(); }
final class InvitesListLoading extends InvitesListState { const InvitesListLoading(); }
final class InvitesListSuccess extends InvitesListState {
  final List<InviteModel> invites;
  const InvitesListSuccess(this.invites);
  @override List<Object?> get props => [invites];
}
final class InvitesListFailure extends InvitesListState {
  final String message;
  const InvitesListFailure(this.message);
  @override List<Object?> get props => [message];
}
