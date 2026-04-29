import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../data/repo/workspace_dashboard_repo.dart';
import '../../cubit/workspace_dashboard_cubit.dart';
import 'dashboard_stats_grid.dart';
import 'dashboard_most_loaded_card.dart';
import 'quick_actions_row.dart';
import 'dashboard_recent_activities_list.dart';

class WorkspaceDashboardContent extends StatelessWidget {
  final DashboardStats stats;
  final bool isAdmin;

  const WorkspaceDashboardContent({
    super.key,
    required this.stats,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.card,
      onRefresh: () => context.read<WorkspaceDashboardCubit>().load(forceRefresh: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('overview'.tr(),
                    style: AppTextStyles.labelMedium
                        .copyWith(color: AppColors.textSecondary))
                .animate()
                .fadeIn(),
            SizedBox(height: 12.h),
            DashboardStatsGrid(stats: stats),
            SizedBox(height: 28.h),
            DashboardUserCard(role: stats.role ?? 'member')
                .animate()
                .fadeIn(delay: 300.ms)
                .slideY(begin: 0.2),
            SizedBox(height: 28.h),
            Text('quick_actions'.tr(), style: AppTextStyles.h3)
                .animate()
                .fadeIn(delay: 200.ms),
            SizedBox(height: 16.h),
            QuickActionsRow(isAdmin: isAdmin).animate().fadeIn(delay: 400.ms),
            
            if (isAdmin) ...[
              SizedBox(height: 28.h),
              Text('quick_events'.tr(), style: AppTextStyles.h3)
                  .animate()
                  .fadeIn(delay: 500.ms),
              SizedBox(height: 16.h),
              stats.recentActivities.isEmpty
                  ? Container(
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        color: AppColors.bgSurface,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: AppColors.textSecondary, size: 20.sp),
                          SizedBox(width: 12.w),
                          Text('no_recent_activities'.tr(), 
                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                        ],
                      ),
                    ).animate().fadeIn(delay: 600.ms)
                  : DashboardRecentActivitiesList(activities: stats.recentActivities)
                      .animate()
                      .fadeIn(delay: 600.ms),
            ],
          ],
        ),
      ),
    );
  }
}
