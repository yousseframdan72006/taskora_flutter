import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/models/user_model.dart';
import 'package:easy_localization/easy_localization.dart';

class TaskAssigneesSelector extends StatelessWidget {
  final List<UserModel> members;
  final List<String> selectedAssignees;
  final Function(String, bool) onSelected;

  const TaskAssigneesSelector({
    super.key,
    required this.members,
    required this.selectedAssignees,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('assign_users'.tr(), style: AppTextStyles.labelLarge)
            .animate()
            .fadeIn(delay: 200.ms),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: members.map((m) {
            final isSelected = selectedAssignees.contains(m.id);
            return FilterChip(
              selected: isSelected,
              label: Text(m.name),
              onSelected: (val) => onSelected(m.id, val),
              selectedColor: AppColors.primary.withValues(alpha: 0.2),
              checkmarkColor: AppColors.primary,
              backgroundColor: AppColors.bgSurface,
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            );
          }).toList(),
        ).animate().fadeIn(delay: 220.ms),
      ],
    );
  }
}
