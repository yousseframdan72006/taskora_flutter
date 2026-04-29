class UserModel {
  final String id;
  final String name;
  final String email;
  final String? role;
  final String? avatarUrl;
  final String? workspaceId;
  final WorkspaceSummary? workspace;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.role,
    this.avatarUrl,
    this.workspaceId,
    this.workspace,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    String? role = json['role']?.toString();
    if (role == null && json['pivot'] != null) {
      role = json['pivot']['role']?.toString();
    }
    
    return UserModel(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        role: role,
        avatarUrl: json['avatar_url']?.toString(),
        workspaceId: json['workspace_id']?.toString(),
        workspace: json['workspace'] != null
            ? WorkspaceSummary.fromJson(json['workspace'])
            : null,
      );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'workspace_id': workspaceId,
      };

  bool get hasWorkspace =>
      workspaceId != null && workspaceId!.isNotEmpty;
}

class WorkspaceSummary {
  final String id;
  final String name;

  const WorkspaceSummary({required this.id, required this.name});

  factory WorkspaceSummary.fromJson(Map<String, dynamic> json) =>
      WorkspaceSummary(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
      );
}
