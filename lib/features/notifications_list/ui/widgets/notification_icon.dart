import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';

class NotificationIcon extends StatelessWidget {
  final String type;

  const NotificationIcon({super.key, required this.type});

  IconData _getIcon() {
    switch (type) {
      case 'task_assigned':
        return Icons.assignment_ind_outlined;
      case 'task_status_changed':
      case 'task_updated':
        return Icons.update_rounded;
      case 'comment_added':
      case 'new_comment':
        return Icons.comment_outlined;
      case 'invite_sent':
      case 'workspace_invite':
        return Icons.person_add_outlined;
      case 'project_created':
        return Icons.folder_open_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _getColor() {
    switch (type) {
      case 'task_assigned':
        return AppColors.primary;
      case 'task_status_changed':
      case 'task_updated':
        return AppColors.info;
      case 'comment_added':
      case 'new_comment':
        return AppColors.success;
      case 'invite_sent':
      case 'workspace_invite':
        return AppColors.warning;
      case 'project_created':
        return AppColors.secondary;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(_getIcon(), color: color, size: 20.sp),
    );
  }
}
