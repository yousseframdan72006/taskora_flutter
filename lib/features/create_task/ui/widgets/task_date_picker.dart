import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class TaskDatePicker extends StatelessWidget {
  final DateTime? dueDate;
  final VoidCallback onTap;

  const TaskDatePicker({
    super.key,
    required this.dueDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('due_date'.tr(), style: AppTextStyles.labelLarge)
            .animate()
            .fadeIn(delay: 250.ms),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    color: AppColors.primary, size: 20.sp),
                SizedBox(width: 12.w),
                Text(
                  dueDate?.formatted ?? 'select_due_date_hint'.tr(),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: dueDate == null
                        ? AppColors.textHint
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 280.ms),
      ],
    );
  }
}
