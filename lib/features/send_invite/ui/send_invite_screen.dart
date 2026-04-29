import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/send_invite_cubit.dart';
import '../cubit/send_invite_state.dart';

class SendInviteScreen extends StatefulWidget {
  const SendInviteScreen({super.key});
  @override
  State<SendInviteScreen> createState() => _SendInviteScreenState();
}

class _SendInviteScreenState extends State<SendInviteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  String _selectedRole = 'member';

  @override
  void dispose() { _emailCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SendInviteCubit>(),
      child: BlocListener<SendInviteCubit, SendInviteState>(
        listener: (context, state) {
          if (state is SendInviteSuccess) {
            AppSnackBar.showSuccess(context, 'invitation_sent'.tr());
            _emailCtrl.clear();
          } else if (state is SendInviteFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(title: Text('send_invite'.tr(), style: AppTextStyles.h2)),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBanner(),
                  SizedBox(height: 32.h),
                  AppTextField(
                    label: 'email_address'.tr(),
                    hint: 'email_hint'.tr(),
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icon(Icons.email_outlined,
                        color: AppColors.textSecondary),
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'email_required'.tr();
                      if (!v.contains('@')) return 'email_invalid'.tr();
                      return null;
                    },
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                  SizedBox(height: 20.h),
                  Text('role'.tr(), style: AppTextStyles.labelLarge)
                      .animate().fadeIn(delay: 200.ms),
                  SizedBox(height: 10.h),
                  _buildRoleSelector().animate().fadeIn(delay: 250.ms),
                  SizedBox(height: 32.h),
                  BlocBuilder<SendInviteCubit, SendInviteState>(
                    builder: (context, state) => AppButton(
                      text: 'send_invitation'.tr(),
                      isLoading: state is SendInviteLoading,
                      leadingIcon: const Icon(Icons.send_rounded,
                          color: Colors.white, size: 18),
                      onTap: () => _submit(context),
                    ).animate().fadeIn(delay: 300.ms),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.person_add_outlined, color: AppColors.primary, size: 28.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('invite_team_members'.tr(), style: AppTextStyles.labelLarge
                    .copyWith(color: AppColors.primary)),
                SizedBox(height: 4.h),
                Text('invite_notification_hint'.tr(),
                    style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95));
  }

  Widget _buildRoleSelector() {
    return Row(
      children: ['member', 'admin'].map((role) {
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
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    role == 'admin'
                        ? Icons.admin_panel_settings_outlined
                        : Icons.person_outline,
                    color: isSelected ? AppColors.primary : AppColors.textSecondary,
                    size: 22.sp,
                  ),
                  SizedBox(height: 4.h),
                  Text('role_$role'.tr(),
                      style: AppTextStyles.labelMedium.copyWith(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _submit(BuildContext ctx) {
    if (_formKey.currentState?.validate() ?? false) {
      ctx.read<SendInviteCubit>().send(
            _emailCtrl.text.trim(),
            _selectedRole,
          );
    }
  }
}