import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/models/notification_model.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/notifications_list_repo.dart';
import 'notifications_list_state.dart';

class NotificationsListCubit extends Cubit<NotificationsListState> {
  final NotificationsListRepo _repo;
  NotificationsListCubit(this._repo) : super(const NotificationsListInitial());

  Future<void> load() async {
    emit(const NotificationsListLoading());
    final result = await _repo.getAll();
    switch (result) {
      case ApiSuccess(:final data):
        emit(NotificationsListSuccess(data));
      case ApiFailure(:final message):
        emit(NotificationsListFailure(message));
    }
  }

  /// Optimistically mark a single notification as read in the UI,
  /// then sync with the backend.
  Future<void> markAsRead(String id) async {
    _optimisticallyMarkAsRead([id]);
    await _repo.markAsRead(id);
  }

  /// Optimistically mark ALL notifications as read immediately in the UI,
  /// then sync with the backend. Called when the user leaves the screen.
  Future<void> markAllAsRead() async {
    final current = state;
    if (current is! NotificationsListSuccess) return;
    final hasUnread = current.notifications.any((n) => n.readAt == null);
    if (!hasUnread) return; // nothing to do

    // Update UI instantly
    _optimisticallyMarkAsRead(
      current.notifications.map((n) => n.id).toList(),
    );
    // Fire and forget — backend catches up in the background
    await _repo.markAllAsRead();
  }

  // ─── helpers ────────────────────────────────────────────────────────────────

  void _optimisticallyMarkAsRead(List<String> ids) {
    final current = state;
    if (current is! NotificationsListSuccess) return;
    final now = DateTime.now().toIso8601String();
    final updated = current.notifications.map((n) {
      if (ids.contains(n.id) && n.readAt == null) {
        return NotificationModel(
          id: n.id,
          title: n.title,
          message: n.message,
          type: n.type,
          readAt: now,
          createdAt: n.createdAt,
        );
      }
      return n;
    }).toList();
    emit(NotificationsListSuccess(updated));
  }
}
