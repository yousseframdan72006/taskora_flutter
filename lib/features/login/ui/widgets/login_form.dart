import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../cubit/login_cubit.dart';
import '../../cubit/login_state.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            label: 'email'.tr(),
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            prefixIcon:
                Icon(Icons.email_outlined, color: AppColors.textSecondary),
            validator: (v) {
              if (v == null || v.isEmpty) return 'email_required'.tr();
              if (!v.contains('@')) return 'email_invalid'.tr();
              return null;
            },
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 200.ms)
              .slideY(begin: 0.2),
          SizedBox(height: 16.h),
          AppTextField(
            label: 'password'.tr(),
            controller: _passwordCtrl,
            isPassword: true,
            prefixIcon:
                Icon(Icons.lock_outline, color: AppColors.textSecondary),
            validator: (v) {
              if (v == null || v.isEmpty) return 'password_required'.tr();
              if (v.length < 6) return 'password_min_6'.tr();
              return null;
            },
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 300.ms)
              .slideY(begin: 0.2),
          SizedBox(height: 8.h),

          // ── Forgot password link ─────────────────────────────────────────
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => context.push(Routes.forgotPassword),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                minimumSize: Size.zero,
              ),
              child: Text(
                'forgot_password'.tr(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms, delay: 350.ms),

          SizedBox(height: 20.h),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return AppButton(
                text: 'login'.tr(),
                isLoading: state is LoginLoading,
                onTap: _submit,
              ).animate().fadeIn(duration: 400.ms, delay: 400.ms);
            },
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().login(
            _emailCtrl.text.trim(),
            _passwordCtrl.text,
          );
    }
  }
}
