import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('create_account'.tr(), style: AppTextStyles.display)
            .animate()
            .fadeIn(duration: 400.ms)
            .slideX(begin: -0.2, end: 0),
        SizedBox(height: 8.h),
        Text(
          'create_account_desc'.tr(),
          style: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.textSecondary),
        ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
      ],
    );
  }
}
