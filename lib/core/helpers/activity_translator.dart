import 'package:easy_localization/easy_localization.dart';

class ActivityTranslator {
  static String translate(String description) {
    // 1. created a new project
    final createProjectRegex = RegExp(r"^(.*?) created a new project '(.*?)'\.$");
    if (createProjectRegex.hasMatch(description)) {
      final match = createProjectRegex.firstMatch(description)!;
      return "activity_create_project".tr(namedArgs: {'user': match.group(1)!, 'project': match.group(2)!});
    }

    // 2. updated project
    final updateProjectRegex = RegExp(r"^(.*?) updated project '(.*?)'\.$");
    if (updateProjectRegex.hasMatch(description)) {
      final match = updateProjectRegex.firstMatch(description)!;
      return "activity_update_project".tr(namedArgs: {'user': match.group(1)!, 'project': match.group(2)!});
    }

    // 3. deleted project
    final deleteProjectRegex = RegExp(r"^(.*?) deleted project '(.*?)'\.$");
    if (deleteProjectRegex.hasMatch(description)) {
      final match = deleteProjectRegex.firstMatch(description)!;
      return "activity_delete_project".tr(namedArgs: {'user': match.group(1)!, 'project': match.group(2)!});
    }

    // 4. created a new task
    final createTaskRegex = RegExp(r"^(.*?) created a new task '(.*?)'\.$");
    if (createTaskRegex.hasMatch(description)) {
      final match = createTaskRegex.firstMatch(description)!;
      return "activity_create_task".tr(namedArgs: {'user': match.group(1)!, 'task': match.group(2)!});
    }

    // 5. updated task
    final updateTaskRegex = RegExp(r"^(.*?) updated task '(.*?)'\.$");
    if (updateTaskRegex.hasMatch(description)) {
      final match = updateTaskRegex.firstMatch(description)!;
      return "activity_update_task".tr(namedArgs: {'user': match.group(1)!, 'task': match.group(2)!});
    }

    // 6. deleted task
    final deleteTaskRegex = RegExp(r"^(.*?) deleted task '(.*?)'\.$");
    if (deleteTaskRegex.hasMatch(description)) {
      final match = deleteTaskRegex.firstMatch(description)!;
      return "activity_delete_task".tr(namedArgs: {'user': match.group(1)!, 'task': match.group(2)!});
    }

    // 7. changed task status
    final changeTaskStatusRegex = RegExp(r"^(.*?) changed task '(.*?)' status to '(.*?)'\.$");
    if (changeTaskStatusRegex.hasMatch(description)) {
      final match = changeTaskStatusRegex.firstMatch(description)!;
      return "activity_change_task_status".tr(namedArgs: {
        'user': match.group(1)!,
        'task': match.group(2)!,
        'status': match.group(3)!.tr()
      });
    }

    // 8. assigned to task
    final assignTaskRegex = RegExp(r"^(.*?) assigned '(.*?)' to task '(.*?)'\.$");
    if (assignTaskRegex.hasMatch(description)) {
      final match = assignTaskRegex.firstMatch(description)!;
      return "activity_assign_task".tr(namedArgs: {'user': match.group(1)!, 'assignee': match.group(2)!, 'task': match.group(3)!});
    }

    // 9. added members to project
    final addMembersProjectRegex = RegExp(r"^(.*?) added (.*?) members to project '(.*?)'\.$");
    if (addMembersProjectRegex.hasMatch(description)) {
      final match = addMembersProjectRegex.firstMatch(description)!;
      return "activity_add_members_project".tr(namedArgs: {'user': match.group(1)!, 'count': match.group(2)!, 'project': match.group(3)!});
    }

    // 10. removed from project
    final removeProjectRegex = RegExp(r"^(.*?) removed '(.*?)' from project '(.*?)'\.$");
    if (removeProjectRegex.hasMatch(description)) {
      final match = removeProjectRegex.firstMatch(description)!;
      return "activity_remove_project".tr(namedArgs: {'user': match.group(1)!, 'member': match.group(2)!, 'project': match.group(3)!});
    }

    // 11. removed from workspace
    final removeWorkspaceRegex = RegExp(r"^(.*?) removed '(.*?)' from the workspace\.$");
    if (removeWorkspaceRegex.hasMatch(description)) {
      final match = removeWorkspaceRegex.firstMatch(description)!;
      return "activity_remove_workspace".tr(namedArgs: {'user': match.group(1)!, 'member': match.group(2)!});
    }

    // 12. updated role
    final updateRoleRegex = RegExp(r"^(.*?) updated '(.*?)' role to (.*?)\.$");
    if (updateRoleRegex.hasMatch(description)) {
      final match = updateRoleRegex.firstMatch(description)!;
      return "activity_update_role".tr(namedArgs: {
        'user': match.group(1)!,
        'member': match.group(2)!,
        'role': 'role_${match.group(3)!}'.tr()
      });
    }

    // 13. accepted invite
    final acceptInviteRegex = RegExp(r"^(.*?) accepted the invite and joined the workspace as (.*?)\.$");
    if (acceptInviteRegex.hasMatch(description)) {
      final match = acceptInviteRegex.firstMatch(description)!;
      return "activity_accept_invite".tr(namedArgs: {
        'user': match.group(1)!,
        'role': 'role_${match.group(2)!}'.tr()
      });
    }

    // 14. left workspace
    final leaveWorkspaceRegex = RegExp(r"^(.*?) left the workspace\.$");
    if (leaveWorkspaceRegex.hasMatch(description)) {
      final match = leaveWorkspaceRegex.firstMatch(description)!;
      return "activity_leave_workspace".tr(namedArgs: {'user': match.group(1)!});
    }

    return description;
  }
}
