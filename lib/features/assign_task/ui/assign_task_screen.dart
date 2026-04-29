import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:taskora/core/widgets/app_widgets.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/models/user_model.dart';
import '../cubit/assign_task_cubit.dart';
import '../cubit/assign_task_state.dart';

class AssignTaskScreen extends StatefulWidget {
  final String taskId;
  const AssignTaskScreen({super.key, required this.taskId});

  @override
  State<AssignTaskScreen> createState() => _AssignTaskScreenState();
}

class _AssignTaskScreenState extends State<AssignTaskScreen> {
  String? _selectedUserId;
  String _selectedRole = 'assignee';

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AssignTaskCubit>()..fetchMembers(),
      child: BlocListener<AssignTaskCubit, AssignTaskState>(
        listener: (context, state) {
          if (state is AssignTaskSuccess) {
            AppSnackBar.showSuccess(context, 'user_assigned'.tr());
            context.pop();
          } else if (state is AssignTaskFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar:
              AppBar(title: Text('assign_task'.tr(), style: AppTextStyles.h2)),
          body: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                        color: AppColors.warning.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline,
                          color: AppColors.warning, size: 20.sp),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          'assign_task_hint'.tr(),
                          style: AppTextStyles.caption
                              .copyWith(color: AppColors.warning),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn().slideY(begin: 0.1),
                SizedBox(height: 24.h),
                Text('select_members'.tr(), style: AppTextStyles.labelLarge)
                    .animate()
                    .fadeIn(delay: 50.ms),
                SizedBox(height: 12.h),
                Expanded(
                  child: BlocBuilder<AssignTaskCubit, AssignTaskState>(
                    builder: (context, state) {
                      if (state is AssignTaskLoading) {
                        return const Center(child: LoadingWidget(size: 40));
                      }
                      if (state is WorkspaceMembersLoaded) {
                        return ListView.builder(
                          itemCount: state.members.length,
                          itemBuilder: (context, index) {
                            final member = state.members[index];
                            final isSelected = _selectedUserId == member.id;
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              decoration: BoxDecoration(
                                color: AppColors.card,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.border),
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 4.h),
                                leading: CircleAvatar(
                                  backgroundColor: isSelected
                                      ? AppColors.primary
                                      : AppColors.bgSurface,
                                  child: Text(member.name[0].toUpperCase(),
                                      style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : AppColors.textPrimary)),
                                ),
                                title: Text(member.name,
                                    style: AppTextStyles.bodyMedium),
                                subtitle: Text(member.email,
                                    style: AppTextStyles.caption),
                                trailing: isSelected
                                    ? Icon(Icons.check_circle,
                                        color: AppColors.primary)
                                    : null,
                                onTap: () =>
                                    setState(() => _selectedUserId = member.id),
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
                SizedBox(height: 24.h),
                Text('role_in_project'.tr(), style: AppTextStyles.labelLarge)
                    .animate()
                    .fadeIn(delay: 200.ms),
                SizedBox(height: 12.h),
                _buildRoleSelector().animate().fadeIn(delay: 250.ms),
                const Spacer(),
                BlocBuilder<AssignTaskCubit, AssignTaskState>(
                  builder: (context, state) => AppButton(
                    text: 'assign_user'.tr(),
                    isLoading: state is AssignTaskLoading,
                    onTap: () {
                      if (_selectedUserId == null) {
                        AppSnackBar.showWarning(
                            context, 'please_select_member'.tr());
                        return;
                      }
                      context.read<AssignTaskCubit>().assign(
                            taskId: widget.taskId,
                            userId: _selectedUserId!,
                            role: _selectedRole,
                          );
                    },
                  ).animate().fadeIn(delay: 300.ms),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleSelector() {
    return Row(
      children: ['assignee', 'reviewer'].map((role) {
        final isSelected = _selectedRole == role;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedRole = role),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.symmetric(vertical: 12.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.15)
                    : AppColors.bgSurface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Text(
                'role_$role'.tr(),
                textAlign: TextAlign.center,
                style: AppTextStyles.labelMedium.copyWith(
                  color:
                      isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
