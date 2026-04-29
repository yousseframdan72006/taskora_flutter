class NotificationModel {
  final String id;
  final String title;
  final String message;

  /// Semantic type stored in the data payload (e.g. "task_assigned").
  final String type;
  final String? readAt;
  final String createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    this.readAt,
    required this.createdAt,
  });

  /// Laravel stores the notification payload in a nested `data` JSON column.
  ///
  /// API response structure (per SendPushNotification job):
  /// {
  ///   "id":              "uuid",           ← top-level
  ///   "type":            "task_assigned",  ← top-level (short type from job)
  ///   "data": {                            ← JSON payload stored in DB
  ///     "title": "🎯 مهمة جديدة",
  ///     "body":  "تم إسناد مهمة جديدة لك: X",
  ///     "type":  "task_assigned",
  ///     "task_id": "...",
  ///   },
  ///   "read_at":     null,                 ← top-level
  ///   "created_at":  "2026-...",           ← top-level
  /// }
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    // The nested data column holds the actual content
    final payload = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : <String, dynamic>{};

    return NotificationModel(
      // Always from top-level
      id: (json['id'] ?? '').toString(),
      readAt: json['read_at']?.toString(),
      createdAt: (json['created_at'] ?? '').toString(),
      // The job stores type at both top-level and inside payload
      type: (json['type'] ?? payload['type'] ?? '').toString(),
      // Content is inside the payload; key is 'body' (set by SendPushNotification job)
      title: (payload['title'] ?? json['title'] ?? 'Notification').toString(),
      message: (payload['body'] ?? payload['message'] ?? json['message'] ?? '').toString(),
    );
  }
}
