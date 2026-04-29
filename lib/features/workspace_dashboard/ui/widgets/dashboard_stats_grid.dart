import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/theming/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../data/repo/workspace_dashboard_repo.dart';
import 'stat_card.dart';

class DashboardStatsGrid extends StatelessWidget {
  final DashboardStats stats;
  const DashboardStatsGrid({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'projects'.tr(),
        stats.totalProjects,
        Icons.folder_outlined,
        AppColors.primary
      ),
      (
        'members'.tr(),
        stats.totalMembers,
        Icons.people_outline,
        AppColors.secondary
      ),
      ('tasks'.tr(), stats.totalTasks, Icons.task_alt_outlined, AppColors.info),
      ('done'.tr(), stats.doneTasks, Icons.check_circle_outline, AppColors.success),
      (
        'in_progress'.tr(),
        stats.inProgressTasks,
        Icons.pending_outlined,
        AppColors.warning
      ),
      (
        'pending'.tr(),
        stats.pendingTasks,
        Icons.hourglass_empty,
        AppColors.textSecondary
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 1.5,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => StatCard(
        label: items[i].$1,
        value: items[i].$2,
        icon: items[i].$3,
        color: items[i].$4,
      )
          .animate()
          .fadeIn(delay: Duration(milliseconds: i * 80))
          .slideY(begin: 0.3),
    );
  }
}
