import 'package:equatable/equatable.dart';
import '../data/repo/workspace_dashboard_repo.dart';

sealed class WorkspaceDashboardState extends Equatable {
  const WorkspaceDashboardState();
  @override List<Object?> get props => [];
}
final class WorkspaceDashboardInitial extends WorkspaceDashboardState { const WorkspaceDashboardInitial(); }
final class WorkspaceDashboardLoading extends WorkspaceDashboardState { const WorkspaceDashboardLoading(); }
final class WorkspaceDashboardSuccess extends WorkspaceDashboardState {
  final DashboardStats stats;
  const WorkspaceDashboardSuccess(this.stats);
  @override List<Object?> get props => [stats];
}
final class WorkspaceDashboardFailure extends WorkspaceDashboardState {
  final String message;
  const WorkspaceDashboardFailure(this.message);
  @override List<Object?> get props => [message];
}
final class WorkspaceDashboardNoWorkspace extends WorkspaceDashboardState {
  const WorkspaceDashboardNoWorkspace();
}
