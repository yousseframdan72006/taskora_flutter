import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';

class RegisterLoginLink extends StatelessWidget {
  const RegisterLoginLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("${'already_have_account'.tr()} ",
            style: AppTextStyles.bodyMedium
                .copyWith(color: AppColors.textSecondary)),
        GestureDetector(
          onTap: () => context.pop(),
          child: Text(
            'sign_in'.tr(),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 400.ms, delay: 500.ms);
  }
}
