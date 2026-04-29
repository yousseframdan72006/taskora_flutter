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
import '../cubit/assign_project_users_cubit.dart';
import '../cubit/assign_project_users_state.dart';

class AssignProjectUsersScreen extends StatefulWidget {
  final String projectId;
  const AssignProjectUsersScreen({super.key, required this.projectId});

  @override
  State<AssignProjectUsersScreen> createState() =>
      _AssignProjectUsersScreenState();
}

class _AssignProjectUsersScreenState extends State<AssignProjectUsersScreen> {
  final List<String> _selectedUserIds = [];
  String _selectedRole = 'member';

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AssignProjectUsersCubit>()..fetchMembers(),
      child: BlocListener<AssignProjectUsersCubit, AssignProjectUsersState>(
        listener: (context, state) {
          if (state is AssignProjectUsersSuccess) {
            AppSnackBar.showSuccess(context, 'user_assigned'.tr());
            context.pop();
          } else if (state is AssignProjectUsersFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(
              title:
                  Text('assign_project_users'.tr(), style: AppTextStyles.h2)),
          body: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text('select_members'.tr(), style: AppTextStyles.labelLarge)
                    .animate()
                    .fadeIn(delay: 50.ms),
                SizedBox(height: 12.h),
                Expanded(
                  child: BlocBuilder<AssignProjectUsersCubit,
                      AssignProjectUsersState>(
                    builder: (context, state) {
                      if (state is AssignProjectUsersLoading) {
                        return const Center(child: LoadingWidget(size: 40));
                      }
                      if (state is WorkspaceMembersLoaded) {
                        return ListView.builder(
                          itemCount: state.members.length,
                          itemBuilder: (context, index) {
                            final member = state.members[index];
                            final isSelected =
                                _selectedUserIds.contains(member.id);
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
                                trailing: Checkbox(
                                  value: isSelected,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        _selectedUserIds.add(member.id);
                                      } else {
                                        _selectedUserIds.remove(member.id);
                                      }
                                    });
                                  },
                                  activeColor: AppColors.primary,
                                ),
                                onTap: () {
                                  setState(() {
                                    if (isSelected) {
                                      _selectedUserIds.remove(member.id);
                                    } else {
                                      _selectedUserIds.add(member.id);
                                    }
                                  });
                                },
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
                const Spacer(),
                BlocBuilder<AssignProjectUsersCubit, AssignProjectUsersState>(
                  builder: (context, state) => AppButton(
                    text: 'assign_member'.tr(),
                    isLoading: state is AssignProjectUsersLoading,
                    onTap: () {
                      if (_selectedUserIds.isEmpty) {
                        AppSnackBar.showWarning(
                            context, 'please_select_at_least_one_member'.tr());
                        return;
                      }
                      context.read<AssignProjectUsersCubit>().assign(
                            projectId: widget.projectId,
                            userIds: _selectedUserIds,
                            role: 'member', // Default to member since project admin is removed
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


}
