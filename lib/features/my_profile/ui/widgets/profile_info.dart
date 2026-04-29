import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class ProfileInfo extends StatelessWidget {
  final String name;
  final String email;
  final String? role;
  final String? workspaceName;

  const ProfileInfo({
    super.key,
    required this.name,
    required this.email,
    this.role,
    this.workspaceName,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(name, style: AppTextStyles.display.copyWith(fontSize: 24.sp)),
          SizedBox(height: 4.h),
          Text(email,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textSecondary)),
          if (role != null || workspaceName != null) SizedBox(height: 12.h),
          if (role != null || workspaceName != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (role != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.shield_outlined, size: 14.sp, color: AppColors.primary),
                        SizedBox(width: 4.w),
                        Text(
                          role == 'admin' ? 'role_admin'.tr() : 'role_member'.tr(),
                          style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                if (role != null && workspaceName != null) SizedBox(width: 8.w),
                if (workspaceName != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: AppColors.info.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.business_outlined, size: 14.sp, color: AppColors.info),
                        SizedBox(width: 4.w),
                        Text(
                          workspaceName!,
                          style: AppTextStyles.caption.copyWith(color: AppColors.info, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms);
  }
}

