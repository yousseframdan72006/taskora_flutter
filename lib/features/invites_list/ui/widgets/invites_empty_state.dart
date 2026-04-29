import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class InvitesEmptyState extends StatelessWidget {
  const InvitesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.business_center_outlined,
                size: 64.sp, color: AppColors.primary),
          ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
          SizedBox(height: 24.h),
          Text('no_workspace_yet'.tr(),
              style: AppTextStyles.h2, textAlign: TextAlign.center),
          SizedBox(height: 12.h),
          Text(
            'no_workspace_desc'.tr(),
            style: AppTextStyles.bodyMedium
                .copyWith(color: AppColors.textSecondary, height: 1.5),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40.h),
          AppButton(
            text: 'create_new_workspace'.tr(),
            leadingIcon: Icon(Icons.add_business_rounded,
                color: Colors.white, size: 20.sp),
            onTap: () => context.push(Routes.createWorkspace),
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
        ],
      ),
    );
  }
}
