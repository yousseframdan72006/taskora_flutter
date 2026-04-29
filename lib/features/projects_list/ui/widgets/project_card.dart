import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/models/project_model.dart';
import 'project_status_badge.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;
  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(Routes.projectDetails, arguments: project.id),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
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
              children: [
                Expanded(
                  child: Text(
                    project.name,
                    style: AppTextStyles.h3,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                ProjectStatusBadge(status: project.status),
              ],
            ),
            if (project.description != null &&
                project.description!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Text(
                project.description!,
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textSecondary),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (project.dueDate != null)
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: 14.sp, color: AppColors.textHint),
                      SizedBox(width: 4.w),
                      Text(project.dueDate!.formattedDate,
                          style: AppTextStyles.caption),
                    ],
                  )
                else
                  const SizedBox(),
                Row(
                  children: [
                    Icon(Icons.people_outline,
                        size: 16.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Text('${project.members.length}',
                        style: AppTextStyles.labelMedium),
                    if (project.tasksCount != null) ...[
                      SizedBox(width: 12.w),
                      Icon(Icons.task_alt_outlined,
                          size: 16.sp, color: AppColors.textSecondary),
                      SizedBox(width: 4.w),
                      Text('${project.tasksCount}',
                          style: AppTextStyles.labelMedium),
                    ],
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
