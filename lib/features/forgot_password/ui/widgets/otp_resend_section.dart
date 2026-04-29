import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:taskora/features/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:taskora/features/forgot_password/cubit/forgot_password_state.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';

class OtpResendSection extends StatelessWidget {
  final bool canResend;
  final int secondsLeft;

  const OtpResendSection({
    super.key,
    required this.canResend,
    required this.secondsLeft,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
      builder: (context, state) {
        return Center(
          child: canResend
              ? TextButton(
                  onPressed: state is ForgotPasswordLoading
                      ? null
                      : () => context.read<ForgotPasswordCubit>().resendOtp(),
                  child: Text(
                    'resend_otp'.tr(),
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : Text(
                  'resend_in'.tr(args: ['$secondsLeft']),
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.textSecondary),
                ),
        );
      },
    ).animate().fadeIn(delay: 350.ms);
  }
}
