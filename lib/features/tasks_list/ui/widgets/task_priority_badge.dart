import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';

class TaskPriorityBadge extends StatelessWidget {
  final String priority;
  const TaskPriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority.toLowerCase()) {
      case 'high':
        color = AppColors.error;
        break;
      case 'medium':
        color = AppColors.warning;
        break;
      default:
        color = AppColors.info;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_rounded, color: color, size: 12.sp),
          SizedBox(width: 4.w),
          Text('priority_${priority.toLowerCase()}'.tr(),
              style: TextStyle(
                  color: color, fontSize: 10.sp, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
