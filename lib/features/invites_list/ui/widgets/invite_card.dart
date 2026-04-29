import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/features/invite_action/cubit/invite_action_cubit.dart';
import 'package:taskora/features/invite_action/cubit/invite_action_state.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/models/workspace_model.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/widgets/app_button.dart';
import 'invite_role_badge.dart';

class InviteCard extends StatelessWidget {
  final InviteModel invite;
  const InviteCard({super.key, required this.invite});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.business_rounded,
                  color: AppColors.primary, size: 22.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(invite.workspaceName ?? 'workspace'.tr(),
                        style: AppTextStyles.labelLarge),
                    if (invite.inviterName != null)
                      Text('invite_from'.tr(namedArgs: {'name': invite.inviterName!}),
                          style: AppTextStyles.caption),
                  ]),
            ),
            InviteRoleBadge(role: invite.role),
          ]),
          SizedBox(height: 14.h),
          BlocBuilder<InviteActionCubit, InviteActionState>(
            builder: (context, state) {
              final isAcceptLoading = state is InviteActionLoading && state.inviteId == invite.id && state.actionType == 'accept';
              final isDeclineLoading = state is InviteActionLoading && state.inviteId == invite.id && state.actionType == 'decline';
              return Row(children: [
                Expanded(
                  child: AppButton(
                    text: 'accept'.tr(),
                    isLoading: isAcceptLoading,
                    height: 40.h,
                    color: AppColors.success,
                    onTap: () =>
                        context.read<InviteActionCubit>().accept(invite.id),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: AppButton(
                    text: 'decline'.tr(),
                    isLoading: isDeclineLoading,
                    height: 40.h,
                    isOutlined: true,
                    color: AppColors.error,
                    onTap: () =>
                        context.read<InviteActionCubit>().decline(invite.id),
                  ),
                ),
              ]);
            },
          ),
        ],
      ),
    );
  }
}
