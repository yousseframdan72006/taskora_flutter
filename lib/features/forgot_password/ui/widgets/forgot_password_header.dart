import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';

class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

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
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: AppColors.glowPrimary,
          ),
          child:
              Icon(Icons.lock_reset_rounded, color: Colors.white, size: 28.sp),
        ).animate().fadeIn(delay: 100.ms).scale(),

        SizedBox(height: 24.h),

        // ── Title ────────────────────────────────────────────────
        Text('forgot_password'.tr(), style: AppTextStyles.h2)
            .animate()
            .fadeIn(delay: 150.ms)
            .slideY(begin: 0.2),

        SizedBox(height: 8.h),

        Text('forgot_password_subtitle'.tr(),
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textSecondary))
            .animate()
            .fadeIn(delay: 200.ms)
            .slideY(begin: 0.2),
      ],
    );
  }
}
