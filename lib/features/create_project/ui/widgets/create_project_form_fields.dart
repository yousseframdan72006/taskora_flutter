import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_text_field.dart';

class CreateProjectFormFields extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController descCtrl;

  const CreateProjectFormFields({
    super.key,
    required this.nameCtrl,
    required this.descCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: 'project_name'.tr(),
          controller: nameCtrl,
          validator: (v) => v == null || v.isEmpty ? 'field_required'.tr() : null,
        ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'description'.tr(),
          controller: descCtrl,
          maxLines: 4,
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
      ],
    );
  }
}
