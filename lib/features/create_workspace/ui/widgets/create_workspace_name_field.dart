import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/theming/app_colors.dart';

class CreateWorkspaceNameField extends StatelessWidget {
  final TextEditingController controller;

  const CreateWorkspaceNameField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'workspace_name'.tr(),
      hint: 'workspace_name_hint'.tr(),
      controller: controller,
      prefixIcon: Icon(Icons.business_outlined, color: AppColors.textSecondary),
      validator: (v) => v == null || v.isEmpty ? 'name_required'.tr() : null,
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2);
  }
}
