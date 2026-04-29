import 'package:dio/dio.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

class DashboardStats {
  final int totalProjects;
  final int totalTasks;
  final int pendingTasks;
  final int inProgressTasks;
  final int doneTasks;
    final int totalMembers;
    final int unreadNotificationsCount;
    final MostLoadedUser? mostLoadedUser;
    final List<ActivityItem> recentActivities;
    final String? role;

    const DashboardStats({
      required this.totalProjects,
      required this.totalTasks,
      required this.pendingTasks,
      required this.inProgressTasks,
      required this.doneTasks,
      required this.totalMembers,
      required this.unreadNotificationsCount,
      this.mostLoadedUser,
      this.recentActivities = const [],
      this.role,
    });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    final stats = data['stats'] ?? data;
    final mostLoaded = data['most_loaded_user'] ?? data['mostLoadedUser'];
    return DashboardStats(
      totalProjects: stats['total_projects'] as int? ?? 0,
      totalTasks: stats['total_tasks'] as int? ?? 0,
      pendingTasks: stats['pending_tasks'] as int? ?? 0,
      inProgressTasks: stats['in_progress_tasks'] as int? ?? 0,
      doneTasks: stats['done_tasks'] as int? ?? 0,
      totalMembers: stats['total_members'] as int? ?? 0,
      unreadNotificationsCount: stats['unread_notifications_count'] as int? ?? 0,
      mostLoadedUser: mostLoaded != null
          ? MostLoadedUser.fromJson(mostLoaded as Map<String, dynamic>)
          : null,
      recentActivities: (data['recent_activities'] as List<dynamic>?)
              ?.map((e) => ActivityItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      role: data['role']?.toString(),
    );
  }
}

class ActivityItem {
  final String id;
  final String description;
  final String createdAt;

  const ActivityItem({required this.id, required this.description, required this.createdAt});

  factory ActivityItem.fromJson(Map<String, dynamic> json) => ActivityItem(
        id: json['id']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        createdAt: json['created_at']?.toString() ?? '',
      );
}

class MostLoadedUser {
  final String id;
  final String name;
  final int taskCount;

  const MostLoadedUser(
      {required this.id, required this.name, required this.taskCount});

  factory MostLoadedUser.fromJson(Map<String, dynamic> json) => MostLoadedUser(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        taskCount: json['tasks_count'] as int? ?? 0,
      );
}

class WorkspaceDashboardRepo {
  final Dio _dio;
  WorkspaceDashboardRepo(this._dio);

  Future<ApiResult<DashboardStats>> getDashboard() async {
    try {
      final response = await _dio.get(ApiConstants.workspaceDashboard);
      return ApiSuccess(
          DashboardStats.fromJson(response.data as Map<String, dynamic>));
    } catch (e) {
      return ApiFailure(ApiErrorHandler.handle(e));
    }
  }
}
