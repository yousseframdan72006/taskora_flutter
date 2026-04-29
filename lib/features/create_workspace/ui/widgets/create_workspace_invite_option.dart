import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class CreateWorkspaceInviteOption extends StatelessWidget {
  const CreateWorkspaceInviteOption({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => context.push(Routes.invitesList),
        child: Text(
          'check_pending_invites'.tr(),
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
        ),
      ),
    ).animate().fadeIn(delay: 400.ms);
  }
}
