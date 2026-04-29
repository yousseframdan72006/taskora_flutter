import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/helpers/shared_pref_helper.dart';

class QuickActionsRow extends StatelessWidget {
  final bool isAdmin;

  const QuickActionsRow({super.key, required this.isAdmin});

  @override
  Widget build(BuildContext context) {

    final actions = [
      (
        'qa_projects'.tr(),
        Icons.folder_outlined,
        Routes.projectsList,
        AppColors.primary
      ),
      if (isAdmin)
        (
          'qa_new_task'.tr(),
          Icons.add_task_rounded,
          Routes.createTask,
          AppColors.success
        ),
      if (isAdmin)
        (
          'qa_invite'.tr(),
          Icons.person_add_outlined,
          Routes.sendInvite,
          AppColors.secondary
        ),
      (
        'qa_analytics'.tr(),
        Icons.bar_chart_rounded,
        Routes.taskOverview,
        AppColors.info
      ),
    ];

    return Row(
      children: actions
          .map((a) => Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: _ActionButton(
                    label: a.$1,
                    icon: a.$2,
                    route: a.$3,
                    color: a.$4,
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String route;
  final Color color;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.route,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22.sp),
            SizedBox(height: 4.h),
            Text(label,
                style: AppTextStyles.caption.copyWith(color: color),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
