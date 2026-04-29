import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/helpers/shared_pref_helper.dart';
import 'package:taskora/core/networking/dio_factory.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../cubit/invites_list_cubit.dart';
import '../cubit/invites_list_state.dart';
import '../../invite_action/cubit/invite_action_cubit.dart';
import '../../invite_action/cubit/invite_action_state.dart';
import '../../../../core/services/push_notifications_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'widgets/invites_empty_state.dart';
import 'widgets/invites_list_widget.dart';

class InvitesListScreen extends StatelessWidget {
  const InvitesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<InvitesListCubit>()..load()),
        BlocProvider(create: (_) => getIt<InviteActionCubit>()),
      ],
      child: const _InvitesListView(),
    );
  }
}

class _InvitesListView extends StatelessWidget {
  const _InvitesListView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<InviteActionCubit, InviteActionState>(
      listener: (context, state) {
        if (state is InviteAccepted) {
          AppSnackBar.showSuccess(context, 'joined_workspace'.tr());
          context.pushAndRemoveUntil(Routes.workspaceDashboard);
        } else if (state is InviteDeclined) {
          AppSnackBar.showInfo(context, 'decline'.tr());
          context.read<InvitesListCubit>().load();
        } else if (state is InviteActionFailure) {
          AppSnackBar.showError(context, state.message);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bgBase,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.bgBase,
          elevation: 0,
          title: Text('welcome'.tr(), style: AppTextStyles.h2),
          actions: [
            IconButton(
              icon: Icon(Icons.logout_rounded, color: AppColors.error),
              tooltip: 'logout'.tr(),
              onPressed: () async {
                await PushNotificationsService.removeDeviceToken();
                await SharedPrefHelper.clearAuthData();
                DioFactory.clearToken();
                resetAllDataCubits();
                if (context.mounted) {
                  context.pushAndRemoveUntil(Routes.login);
                }
              },
            ),
          ],
        ),
        body: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.card,
          onRefresh: () async {
            context.read<InvitesListCubit>().load();
            await Future.delayed(const Duration(milliseconds: 500));
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                child: BlocBuilder<InvitesListCubit, InvitesListState>(
                  builder: (context, state) => switch (state) {
                    InvitesListLoading() => const ShimmerList(itemCount: 4),
                    InvitesListFailure(:final message) => AppErrorWidget(
                        message: message,
                        onRetry: () => context.read<InvitesListCubit>().load()),
                    InvitesListSuccess(:final invites) => invites.isEmpty
                        ? const InvitesEmptyState()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
                                child: Text('pending_invitations'.tr(),
                                    style: AppTextStyles.h3),
                              ),
                              Expanded(child: InvitesListWidget(invites: invites)),
                            ],
                          ),
                    _ => const SizedBox(),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
