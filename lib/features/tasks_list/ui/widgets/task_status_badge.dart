import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class TaskStatusBadge extends StatelessWidget {
  final String status;
  const TaskStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status.toLowerCase()) {
      case 'done':
        color = AppColors.success;
        break;
      case 'in_progress':
        color = AppColors.warning;
        break;
      case 'pending':
        color = AppColors.textSecondary;
        break;
      default:
        color = AppColors.primary;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        SizedBox(width: 6.w),
        Text(status.tr(),
            style: AppTextStyles.labelMedium.copyWith(color: color)),
      ],
    );
  }
}
