import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:taskora/features/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:taskora/features/forgot_password/cubit/forgot_password_state.dart';
import '../../../../core/widgets/app_button.dart';

class ResetPasswordButton extends StatelessWidget {
  final VoidCallback onTap;

  const ResetPasswordButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
      builder: (context, state) {
        return AppButton(
          text: 'reset_password'.tr(),
          isLoading: state is ForgotPasswordLoading,
          onTap: onTap,
        ).animate().fadeIn(delay: 350.ms);
      },
    );
  }
}
