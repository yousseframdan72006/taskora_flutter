import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/models/project_model.dart';

class TaskProjectDropdown extends StatelessWidget {
  final ProjectModel? selectedProject;
  final List<ProjectModel> projects;
  final ValueChanged<ProjectModel?> onChanged;

  const TaskProjectDropdown({
    super.key,
    required this.selectedProject,
    required this.projects,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('projects'.tr(), style: AppTextStyles.labelLarge),
        SizedBox(height: 8.h),
        DropdownButtonFormField<ProjectModel>(
          value: selectedProject,
          dropdownColor: AppColors.card,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.bgSurface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
          ),
          items: projects
              .map((p) => DropdownMenuItem(
                    value: p,
                    child: Text(p.name, style: AppTextStyles.bodyMedium),
                  ))
              .toList(),
          onChanged: onChanged,
          validator: (v) => v == null ? 'field_required'.tr() : null,
          hint: Text('select_project_hint'.tr(),
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textHint)),
        ).animate().fadeIn().slideY(begin: 0.1),
      ],
    );
  }
}
