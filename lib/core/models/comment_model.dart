class CommentModel {
  final String id;
  final String content;
  final String? taskId;
  final String? userId;
  final String? userName;
  final String? createdAt;

  const CommentModel({
    required this.id,
    required this.content,
    this.taskId,
    this.userId,
    this.userName,
    this.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
        id: json['id']?.toString() ?? '',
        content: json['content']?.toString() ?? '',
        taskId: json['task_id']?.toString(),
        userId: json['user_id']?.toString() ?? json['user']?['id']?.toString(),
        userName: json['user']?['name']?.toString(),
        createdAt: json['created_at']?.toString(),
      );
}

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String? type;
  final bool isRead;
  final String? createdAt;
  final Map<String, dynamic>? data;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    this.type,
    this.isRead = false,
    this.createdAt,
    this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final notifiable = json['data'] as Map<String, dynamic>? ?? {};
    return NotificationModel(
      id: json['id']?.toString() ?? '',
      title: notifiable['title']?.toString() ??
          json['title']?.toString() ?? 'Notification',
      body: notifiable['body']?.toString() ??
          json['body']?.toString() ?? '',
      type: json['type']?.toString(),
      isRead: json['read_at'] != null,
      createdAt: json['created_at']?.toString(),
      data: notifiable,
    );
  }
}
