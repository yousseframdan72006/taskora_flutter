import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/user_stats_cubit.dart';
import '../cubit/user_stats_state.dart';

class UserStatsScreen extends StatelessWidget {
  final String userId;
  const UserStatsScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UserStatsCubit>()..load(userId),
      child: _UserStatsView(userId: userId),
    );
  }
}

class _UserStatsView extends StatelessWidget {
  final String userId;
  const _UserStatsView({required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(title: Text('my_performance'.tr(), style: AppTextStyles.h2)),
      body: BlocBuilder<UserStatsCubit, UserStatsState>(
        builder: (context, state) => switch (state) {
          UserStatsLoading() =>
            const ShimmerList(itemCount: 3, itemHeight: 120),
          UserStatsFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<UserStatsCubit>().load(userId)),
          UserStatsSuccess(:final stats) => Builder(
            builder: (context) {
              final statData = stats['stats'] as Map<String, dynamic>? ?? {};
              return RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: AppColors.card,
                onRefresh: () => context.read<UserStatsCubit>().load(userId),
                child: ListView(
                  padding: EdgeInsets.all(24.w),
                  children: [
                    _StatTile(
                      title: 'stat_total_tasks'.tr(),
                      value: statData['total']?.toString() ?? '0',
                      icon: Icons.assignment_ind_outlined,
                      color: AppColors.info,
                    ).animate().fadeIn().slideY(begin: 0.2),
                    _StatTile(
                      title: 'stat_tasks_completed'.tr(),
                      value: statData['done']?.toString() ?? '0',
                      icon: Icons.check_circle_outline,
                      color: AppColors.success,
                    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                    _StatTile(
                      title: 'stat_tasks_pending'.tr(),
                      value: ((statData['todo'] ?? 0) + (statData['in_progress'] ?? 0)).toString(),
                      icon: Icons.hourglass_empty,
                      color: AppColors.warning,
                    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                  ],
                ),
              );
            }
          ),
          _ => const SizedBox(),
        },
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatTile({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(title, style: AppTextStyles.h3),
          ),
          Text(value,
              style: AppTextStyles.display
                  .copyWith(color: color, fontSize: 32.sp)),
        ],
      ),
    );
  }
}
