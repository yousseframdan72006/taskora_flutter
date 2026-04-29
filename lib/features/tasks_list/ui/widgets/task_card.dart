import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/models/task_model.dart';
import 'task_priority_badge.dart';
import 'task_status_badge.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(Routes.taskDetails, arguments: task.id),
      child: Container(
        margin: EdgeInsets.only(bottom: 14.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: AppTextStyles.h3,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8.w),
                TaskPriorityBadge(priority: task.priority),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TaskStatusBadge(status: task.status),
                Row(
                  children: [
                    if (task.dueDate != null) ...[
                      Icon(Icons.calendar_month,
                          size: 14.sp, color: AppColors.textHint),
                      SizedBox(width: 4.w),
                      Text(task.dueDate!.formattedDate,
                          style: AppTextStyles.caption),
                    ],
                    SizedBox(width: 12.w),
                    Icon(Icons.people_alt_outlined,
                        size: 14.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Text('${task.assignees.length}',
                        style: AppTextStyles.labelMedium),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
