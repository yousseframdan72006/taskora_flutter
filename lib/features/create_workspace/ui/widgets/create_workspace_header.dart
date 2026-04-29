import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class CreateWorkspaceHeader extends StatelessWidget {
  const CreateWorkspaceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Icon(Icons.business_rounded, color: Colors.white, size: 36.sp),
        ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
        SizedBox(height: 24.h),
        Text('setup_workspace'.tr(), style: AppTextStyles.display)
            .animate()
            .fadeIn(duration: 500.ms)
            .slideX(begin: -0.2),
        SizedBox(height: 8.h),
        Text(
          'setup_workspace_desc'.tr(),
          style: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.textSecondary),
        ).animate().fadeIn(delay: 100.ms),
      ],
    );
  }
}
