import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/services/push_notifications_service.dart';

import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../cubit/workspace_dashboard_cubit.dart';
import '../cubit/workspace_dashboard_state.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import 'widgets/workspace_dashboard_content.dart';

class WorkspaceDashboardScreen extends StatelessWidget {
  const WorkspaceDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DashboardView();
  }
}

class _DashboardView extends StatefulWidget {
  const _DashboardView();

  @override
  State<_DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<_DashboardView> {
  String _role = 'member';

  @override
  void initState() {
    super.initState();
    _checkRole();
    // Trigger a fresh fetch every time this screen is (re-)entered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIt<WorkspaceDashboardCubit>().load();
    });
    // Silently refresh the badge count whenever a push arrives in foreground
    PushNotificationsService.onNewNotification = () {
      if (mounted) getIt<WorkspaceDashboardCubit>().load();
    };
  }

  @override
  void dispose() {
    // Remove the callback to avoid calling a dead cubit
    PushNotificationsService.onNewNotification = null;
    super.dispose();
  }

  Future<void> _checkRole() async {
    final role = await SharedPrefHelper.getUserRole();
    if (mounted) setState(() => _role = role);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocProvider.value(
        value: getIt<WorkspaceDashboardCubit>(),
        child: BlocBuilder<WorkspaceDashboardCubit, WorkspaceDashboardState>(
          builder: (context, state) {
            int unreadCount = 0;
            if (state is WorkspaceDashboardSuccess) {
              unreadCount = state.stats.unreadNotificationsCount;
            }

            return BlocListener<WorkspaceDashboardCubit, WorkspaceDashboardState>(
              listener: (context, state) {
                if (state is WorkspaceDashboardNoWorkspace) {
                  context.pushToWorkspaceSetup();
                }
              },
              child: Scaffold(
                backgroundColor: AppColors.bgBase,
                appBar: AppBar(
                  automaticallyImplyLeading: false,
                  backgroundColor: AppColors.bgBase,
                  title: GestureDetector(
                    onTap: () => context.push(Routes.workspaceDetails).then((_) {
                      if (context.mounted) {
                        context
                            .read<WorkspaceDashboardCubit>()
                            .load(forceRefresh: true);
                      }
                    }),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('dashboard'.tr(), style: AppTextStyles.h2),
                            Text('workspace_overview'.tr(),
                                style: AppTextStyles.caption),
                          ],
                        ),
                        SizedBox(width: 8.w),
                        Icon(Icons.info_outline,
                            color: AppColors.textSecondary, size: 18.sp),
                      ],
                    ),
                  ),
                  actions: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        IconButton(
                          icon: Icon(Icons.notifications_outlined,
                              color: AppColors.textPrimary),
                          onPressed: () =>
                              context.push(Routes.notificationsList).then((_) {
                            if (context.mounted) {
                              context
                                  .read<WorkspaceDashboardCubit>()
                                  .load(forceRefresh: true);
                            }
                          }),
                        ),
                        if (unreadCount > 0)
                          Positioned(
                            right: 12,
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                unreadCount > 9 ? '9+' : unreadCount.toString(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    IconButton(
                      icon: Icon(Icons.person_outline,
                          color: AppColors.textPrimary),
                      onPressed: () => context.push(Routes.myProfile),
                    ),
                  ],
                ),
                body: switch (state) {
                  WorkspaceDashboardLoading() => const ShimmerList(itemCount: 4),
                  WorkspaceDashboardFailure(:final message) => AppErrorWidget(
                      message: message,
                      onRetry: () => context
                          .read<WorkspaceDashboardCubit>()
                          .load(forceRefresh: true)),
                  WorkspaceDashboardSuccess(:final stats) =>
                    WorkspaceDashboardContent(
                      stats: stats,
                      isAdmin: stats.role == 'admin' || stats.role == 'owner',
                    ),
                  _ => const SizedBox(),
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
