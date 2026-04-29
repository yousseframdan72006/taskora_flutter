import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/helpers/extensions.dart';
import 'package:easy_localization/easy_localization.dart';

class TaskFormFields extends StatelessWidget {
  final TextEditingController titleCtrl;
  final TextEditingController descCtrl;
  final String priority;
  final ValueChanged<String?> onPriorityChanged;

  const TaskFormFields({
    super.key,
    required this.titleCtrl,
    required this.descCtrl,
    required this.priority,
    required this.onPriorityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: 'task_title'.tr(),
          controller: titleCtrl,
          validator: (v) => v == null || v.isEmpty ? 'field_required'.tr() : null,
        ).animate().fadeIn(delay: 50.ms).slideY(begin: 0.1),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'description'.tr(),
          controller: descCtrl,
          maxLines: 3,
        ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
        SizedBox(height: 24.h),
        Text('priority'.tr(), style: AppTextStyles.labelLarge),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          value: priority,
          dropdownColor: AppColors.card,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.bgSurface,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none),
          ),
          items: ['low', 'medium', 'high']
              .map((e) =>
                  DropdownMenuItem(value: e, child: Text('priority_$e'.tr())))
              .toList(),
          onChanged: onPriorityChanged,
        ).animate().fadeIn(delay: 150.ms),
      ],
    );
  }
}
