import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:taskora/features/forgot_password/cubit/forgot_password_cubit.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';

class OtpHeader extends StatelessWidget {
  const OtpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Container(
          width: 56.w,
          height: 56.w,
          decoration: BoxDecoration(
            gradient: AppColors.cyanGradient,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: AppColors.glowCyan,
          ),
          child: Icon(Icons.verified_user_outlined,
              color: Colors.white, size: 28.sp),
        ).animate().fadeIn(delay: 100.ms).scale(),
        SizedBox(height: 24.h),
        Text('enter_otp'.tr(), style: AppTextStyles.h2)
            .animate()
            .fadeIn(delay: 150.ms)
            .slideY(begin: 0.2),
        SizedBox(height: 8.h),
        Text(
          'otp_sent_to'.tr(args: [context.read<ForgotPasswordCubit>().email]),
          style:
              AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
        ).animate().fadeIn(delay: 200.ms),
      ],
    );
  }
}
