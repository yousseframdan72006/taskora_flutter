import 'user_model.dart';

class WorkspaceModel {
  final String id;
  final String name;
  final List<UserModel> members;

  const WorkspaceModel({
    required this.id,
    required this.name,
    this.members = const [],
  });

  factory WorkspaceModel.fromJson(Map<String, dynamic> json) {
    final membersJson = json['members'] as List<dynamic>? ?? [];
    return WorkspaceModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      members: membersJson
          .map((m) => UserModel.fromJson(m as Map<String, dynamic>))
          .toList(),
    );
  }
}

class InviteModel {
  final String id;
  final String email;
  final String role;
  final String status;
  final String? workspaceName;
  final String? inviterName;
  final String? createdAt;

  const InviteModel({
    required this.id,
    required this.email,
    required this.role,
    required this.status,
    this.workspaceName,
    this.inviterName,
    this.createdAt,
  });

  factory InviteModel.fromJson(Map<String, dynamic> json) => InviteModel(
        id: json['id']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        role: json['role']?.toString() ?? 'member',
        status: json['status']?.toString() ?? 'pending',
        workspaceName: json['workspace']?['name']?.toString(),
        inviterName: json['inviter']?['name']?.toString(),
        createdAt: json['created_at']?.toString(),
      );
}
