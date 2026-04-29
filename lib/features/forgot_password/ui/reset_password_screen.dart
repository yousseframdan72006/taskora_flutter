import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordResetSuccess) {
          AppSnackBar.showSuccess(context, 'password_reset_success'.tr());
          // Pop all screens back to login
          context.pushAndRemoveUntil(Routes.login);
        } else if (state is ForgotPasswordFailure) {
          AppSnackBar.showError(context, state.message);
          context.read<ForgotPasswordCubit>().resetToInitial();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bgBase,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: BackButton(color: AppColors.textPrimary),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  // ── Icon ────────────────────────────────────────────────
                  Container(
                    width: 56.w,
                    height: 56.w,
                    decoration: BoxDecoration(
                      gradient: AppColors.successGradient,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: AppColors.glowSuccess,
                    ),
                    child: Icon(Icons.lock_outline_rounded,
                        color: Colors.white, size: 28.sp),
                  ).animate().fadeIn(delay: 100.ms).scale(),

                  SizedBox(height: 24.h),

                  // ── Title ────────────────────────────────────────────────
                  Text('new_password'.tr(), style: AppTextStyles.h2)
                      .animate()
                      .fadeIn(delay: 150.ms)
                      .slideY(begin: 0.2),

                  SizedBox(height: 8.h),

                  Text('new_password_subtitle'.tr(),
                          style: AppTextStyles.bodyMedium
                              .copyWith(color: AppColors.textSecondary))
                      .animate()
                      .fadeIn(delay: 200.ms)
                      .slideY(begin: 0.2),

                  SizedBox(height: 36.h),

                  // ── New password field ───────────────────────────────────
                  AppTextField(
                    label: 'password'.tr(),
                    controller: _passwordCtrl,
                    isPassword: true,
                    prefixIcon: Icon(Icons.lock_outline,
                        color: AppColors.textSecondary),
                    validator: (v) {
                      if (v == null || v.isEmpty)
                        return 'password_required'.tr();
                      if (v.length < 8) return 'password_min'.tr();
                      return null;
                    },
                  ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.2),

                  SizedBox(height: 16.h),

                  // ── Confirm password field ───────────────────────────────
                  AppTextField(
                    label: 'confirm_password'.tr(),
                    controller: _confirmCtrl,
                    isPassword: true,
                    prefixIcon: Icon(Icons.lock_outline,
                        color: AppColors.textSecondary),
                    validator: (v) {
                      if (v == null || v.isEmpty)
                        return 'confirm_password_required'.tr();
                      if (v != _passwordCtrl.text)
                        return 'passwords_no_match'.tr();
                      return null;
                    },
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

                  SizedBox(height: 32.h),

                  // ── Submit button ────────────────────────────────────────
                  BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                    builder: (context, state) {
                      return AppButton(
                        text: 'reset_password'.tr(),
                        isLoading: state is ForgotPasswordLoading,
                        onTap: _submit,
                      ).animate().fadeIn(delay: 350.ms);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ForgotPasswordCubit>().resetPassword(
            password: _passwordCtrl.text,
            passwordConfirmation: _confirmCtrl.text,
          );
    }
  }
}
