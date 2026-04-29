import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/widgets/app_text_field.dart';

class ForgotPasswordForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;

  const ForgotPasswordForm({
    super.key,
    required this.formKey,
    required this.emailController,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: AppTextField(
        label       : 'email'.tr(),
        hint        : 'you@company.com',
        controller  : emailController,
        keyboardType: TextInputType.emailAddress,
        prefixIcon  : Icon(Icons.email_outlined,
            color: AppColors.textSecondary),
        validator: (v) {
          if (v == null || v.isEmpty) return 'email_required'.tr();
          if (!v.contains('@')) return 'email_invalid'.tr();
          return null;
        },
      ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.2),
    );
  }
}
