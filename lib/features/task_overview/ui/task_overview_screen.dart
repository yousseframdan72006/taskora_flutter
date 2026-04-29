import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/task_overview_cubit.dart';
import '../cubit/task_overview_state.dart';

class TaskOverviewScreen extends StatelessWidget {
  const TaskOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaskOverviewCubit>()..load(),
      child: const _TaskOverviewView(),
    );
  }
}

class _TaskOverviewView extends StatelessWidget {
  const _TaskOverviewView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(title: Text('task_overview_analytics'.tr(), style: AppTextStyles.h2)),
      body: BlocBuilder<TaskOverviewCubit, TaskOverviewState>(
        builder: (context, state) => switch (state) {
          TaskOverviewLoading() => const ShimmerList(itemCount: 4, itemHeight: 120),
          TaskOverviewFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<TaskOverviewCubit>().load()),
          TaskOverviewSuccess(:final data) => RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.card,
              onRefresh: () => context.read<TaskOverviewCubit>().load(),
              child: ListView(
                padding: EdgeInsets.all(24.w),
                children: [
                  _StatTile(
                    title: 'stat_total'.tr(),
                    value: (data['stats']?['total'] ?? data['overview']?['total_tasks'])?.toString() ?? '0',
                    icon: Icons.task_alt,
                    color: AppColors.primary,
                  ).animate().fadeIn().slideY(begin: 0.2),
                  _StatTile(
                    title: 'stat_pending'.tr(),
                    value: (data['stats']?['pending'] ?? data['overview']?['pending_tasks'])?.toString() ?? '0',
                    icon: Icons.hourglass_empty,
                    color: AppColors.textSecondary,
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                  _StatTile(
                    title: 'stat_in_progress'.tr(),
                    value: (data['stats']?['in_progress'] ?? data['overview']?['in_progress_tasks'])?.toString() ?? '0',
                    icon: Icons.autorenew,
                    color: AppColors.warning,
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                  _StatTile(
                    title: 'stat_done'.tr(),
                    value: (data['stats']?['done'] ?? data['overview']?['done_tasks'])?.toString() ?? '0',
                    icon: Icons.check_circle_outline,
                    color: AppColors.success,
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                ],
              ),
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
          Text(value, style: AppTextStyles.display.copyWith(color: color, fontSize: 32.sp)),
        ],
      ),
    );
  }
}
