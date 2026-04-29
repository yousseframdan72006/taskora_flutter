import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';

// Placeholder — invite action is handled inline in InvitesListScreen
class InviteActionScreen extends StatelessWidget {
  const InviteActionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(title: Text('Invite Action', style: AppTextStyles.h2)),
      body: Center(
        child: Text('Navigate from invites list',
            style: AppTextStyles.bodyMedium
                .copyWith(color: AppColors.textSecondary)),
      ).animate().fadeIn(),
    );
  }
}
