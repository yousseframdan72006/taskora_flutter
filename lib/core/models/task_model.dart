
import 'comment_model.dart';

class TaskModel {
  final String id;
  final String title;
  final String? description;
  final String status;
  final String priority;
  final String? dueDate;
  final String? projectId;
  final String? workspaceId;
  final List<TaskAssignee> assignees;
  final List<CommentModel> comments;
  final int? commentsCount;
  final String? reportText;
  final String? reportFileUrl;

  const TaskModel({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.priority,
    this.dueDate,
    this.projectId,
    this.workspaceId,
    this.assignees = const [],
    this.comments = const [],
    this.commentsCount,
    this.reportText,
    this.reportFileUrl,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    final assigneesJson = json['users'] as List<dynamic>? ?? [];
    final commentsJson = json['comments'] as List<dynamic>? ?? [];
    return TaskModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString(),
      status: json['status']?.toString() ?? 'pending',
      priority: json['priority']?.toString() ?? 'medium',
      dueDate: json['due_date']?.toString(),
      projectId: json['project_id']?.toString(),
      workspaceId: json['workspace_id']?.toString(),
      assignees: assigneesJson
          .map((a) => TaskAssignee.fromJson(a as Map<String, dynamic>))
          .toList(),
      comments: commentsJson
          .map((c) => CommentModel.fromJson(c as Map<String, dynamic>))
          .toList(),
      commentsCount: json['comments_count'] as int?,
      reportText: json['report_text']?.toString(),
      reportFileUrl: json['report_file_url']?.toString(),
    );
  }

  bool get isPending => status == 'pending';
  bool get isInProgress => status == 'in_progress';
  bool get isReview => status == 'review';
  bool get isDone => status == 'done';
  bool get isHighPriority => priority == 'high';
}

class TaskAssignee {
  final String id;
  final String name;
  final String email;
  final String role;

  const TaskAssignee({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory TaskAssignee.fromJson(Map<String, dynamic> json) {
    final pivot = json['pivot'] as Map<String, dynamic>? ?? {};
    return TaskAssignee(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: pivot['role']?.toString() ?? json['role']?.toString() ?? '',
    );
  }
}
