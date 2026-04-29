import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:taskora/core/helpers/shared_pref_helper.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';

import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../workspace_dashboard/cubit/workspace_dashboard_cubit.dart';
import '../cubit/workspace_details_cubit.dart';
import '../cubit/workspace_details_state.dart';
import 'widgets/workspace_header.dart';
import 'widgets/member_tile.dart';

class WorkspaceDetailsScreen extends StatelessWidget {
  const WorkspaceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<WorkspaceDetailsCubit>()..load(),
      child: const _WorkspaceDetailsView(),
    );
  }
}

class _WorkspaceDetailsView extends StatefulWidget {
  const _WorkspaceDetailsView();

  @override
  State<_WorkspaceDetailsView> createState() => _WorkspaceDetailsViewState();
}

class _WorkspaceDetailsViewState extends State<_WorkspaceDetailsView> {
  String _role = 'member';

  @override
  void initState() {
    super.initState();
    _checkRole();
  }

  Future<void> _checkRole() async {
    final role = await SharedPrefHelper.getUserRole();
    if (mounted) setState(() => _role = role);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(
        title: Text('workspace'.tr(), style: AppTextStyles.h2),
        actions: [
          if (_role == 'owner')
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(Routes.updateWorkspace).then((_) {
                if (context.mounted) {
                  context.read<WorkspaceDetailsCubit>().load();
                  getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
                }
              }),
            ),
        ],
      ),
      body: BlocListener<WorkspaceDetailsCubit, WorkspaceDetailsState>(
        listener: (context, state) {
          if (state is WorkspaceLeftSuccess) {
            context.pushToWorkspaceSetup();
          } else if (state is WorkspaceDetailsFailure) {
            if (state.message == 'no_workspace') {
              SharedPrefHelper.saveHasWorkspace(false);
              SharedPrefHelper.saveUserRole('member');
              context.pushToWorkspaceSetup();
            } else {
              AppSnackBar.showError(context, state.message);
            }
          }
        },
        child: BlocBuilder<WorkspaceDetailsCubit, WorkspaceDetailsState>(
          builder: (context, state) => switch (state) {
            WorkspaceDetailsLoading() => const ShimmerList(itemCount: 3),
            WorkspaceDetailsFailure(:final message) => AppErrorWidget(
                message: message,
                onRetry: () => context.read<WorkspaceDetailsCubit>().load()),
            WorkspaceDetailsSuccess(:final workspace) => RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: AppColors.card,
                onRefresh: () => context.read<WorkspaceDetailsCubit>().load(),
                child: ListView(
                  padding: EdgeInsets.all(20.w),
                  children: [
                    WorkspaceHeader(name: workspace.name)
                        .animate()
                        .fadeIn()
                        .slideY(begin: -0.1),
                    SizedBox(height: 24.h),
                    Text(
                            'members_count'.tr(namedArgs: {
                              'count': workspace.members.length.toString()
                            }),
                            style: AppTextStyles.h3)
                        .animate()
                        .fadeIn(delay: 100.ms),
                    SizedBox(height: 12.h),
                    ...workspace.members.asMap().entries.map((e) => MemberTile(
                          userId: e.value.id,
                          name: e.value.name,
                          role: e.value.role ?? 'member',
                          currentUserRole: _role,
                          onRemove: () => context
                              .read<WorkspaceDetailsCubit>()
                              .removeMember(e.value.id),
                          onChangeRole: (newRole) => context
                              .read<WorkspaceDetailsCubit>()
                              .updateRole(e.value.id, newRole),
                        )
                            .animate()
                            .fadeIn(
                                delay: Duration(milliseconds: 150 + e.key * 60))
                            .slideX(begin: 0.2)),
                    SizedBox(height: 24.h),
                    if (_role == 'owner' || _role == 'admin')
                      AppButton(
                        text: 'invite_team_members'.tr(),
                        leadingIcon: const Icon(Icons.person_add_outlined,
                            color: Colors.white),
                        onTap: () => context.push(Routes.sendInvite),
                      ).animate().fadeIn(delay: 300.ms),
                    
                    if (_role != 'owner') ...[
                      SizedBox(height: 16.h),
                      TextButton.icon(
                        icon: const Icon(Icons.exit_to_app, color: Colors.red),
                        label: Text('leave_workspace'.tr(), style: const TextStyle(color: Colors.red)),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              backgroundColor: AppColors.card,
                              title: Text('leave_workspace'.tr(), style: AppTextStyles.h3),
                              content: Text('are_you_sure_leave_workspace'.tr(), style: AppTextStyles.bodyMedium),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: Text('cancel'.tr(), style: const TextStyle(color: Colors.grey)),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(ctx);
                                    context.read<WorkspaceDetailsCubit>().leaveWorkspace();
                                  },
                                  child: Text('leave_workspace'.tr(), style: const TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );
                        },
                      ).animate().fadeIn(delay: 400.ms),
                    ],
                  ],
                ),
              ),
            _ => const SizedBox(),
          },
        ),
      ),
    );
  }
}
