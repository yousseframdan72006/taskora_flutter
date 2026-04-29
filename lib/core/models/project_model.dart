import 'user_model.dart';

class ProjectModel {
  final String id;
  final String name;
  final String? description;
  final String status;
  final String? dueDate;
  final String? workspaceId;
  final List<UserModel> members;
  final int? tasksCount;
  final int? progress;

  const ProjectModel({
    required this.id,
    required this.name,
    this.description,
    required this.status,
    this.dueDate,
    this.workspaceId,
    this.members = const [],
    this.tasksCount,
    this.progress,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    final membersJson = json['users'] as List<dynamic>? ?? [];
    return ProjectModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      status: json['status']?.toString() ?? 'active',
      dueDate: json['due_date']?.toString(),
      workspaceId: json['workspace_id']?.toString(),
      members: membersJson
          .map((m) => UserModel.fromJson(m as Map<String, dynamic>))
          .toList(),
      tasksCount: json['tasks_count'] as int?,
      progress: json['progress'] as int?,
    );
  }

  bool get isActive => status == 'active';
  bool get isCompleted => status == 'completed';
}
