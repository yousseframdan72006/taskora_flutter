import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/employees_stats_cubit.dart';
import '../cubit/employees_stats_state.dart';

class EmployeesStatsScreen extends StatelessWidget {
  const EmployeesStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EmployeesStatsCubit>()..load(),
      child: const _EmployeesStatsView(),
    );
  }
}

class _EmployeesStatsView extends StatelessWidget {
  const _EmployeesStatsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(title: Text('employees_stats'.tr(), style: AppTextStyles.h2)),
      body: BlocBuilder<EmployeesStatsCubit, EmployeesStatsState>(
        builder: (context, state) => switch (state) {
          EmployeesStatsLoading() => const ShimmerList(itemCount: 5),
          EmployeesStatsFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<EmployeesStatsCubit>().load()),
          EmployeesStatsSuccess(:final stats) => stats.isEmpty
              ? EmptyWidget(
                  title: 'stat_no_data'.tr(),
                  subtitle: 'stat_no_data_subtitle'.tr(),
                  icon: Icons.bar_chart_rounded,
                )
              : RefreshIndicator(
                  color: AppColors.primary,
                  backgroundColor: AppColors.card,
                  onRefresh: () => context.read<EmployeesStatsCubit>().load(),
                  child: ListView.builder(
                    padding: EdgeInsets.all(20.w),
                    itemCount: stats.length,
                    itemBuilder: (_, i) => _EmployeeStatCard(data: stats[i])
                        .animate()
                        .fadeIn(delay: Duration(milliseconds: i * 80))
                        .slideX(begin: 0.1),
                  ),
                ),
          _ => const SizedBox(),
        },
      ),
    );
  }
}

class _EmployeeStatCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const _EmployeeStatCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final name = data['name'] ?? 'Unknown';
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final completed = stats['done']?.toString() ?? '0';
    final pending = ((stats['todo'] ?? 0) + (stats['in_progress'] ?? 0)).toString();

    return Container(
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
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                child: Text(
                  name.toString().isNotEmpty ? name.toString()[0].toUpperCase() : '?',
                  style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18.sp),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(child: Text(name.toString(), style: AppTextStyles.h3)),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatMini(label: 'stat_completed'.tr(), value: completed, color: AppColors.success),
              _StatMini(label: 'stat_pending'.tr(), value: pending, color: AppColors.warning),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatMini extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatMini({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.h2.copyWith(color: color)),
        SizedBox(height: 4.h),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
