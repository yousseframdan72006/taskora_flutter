import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../cubit/register_cubit.dart';
import '../../cubit/register_state.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            label: 'full_name'.tr(),
            hint: 'full_name'.tr(),
            controller: _nameCtrl,
            prefixIcon:
                Icon(Icons.person_outline, color: AppColors.textSecondary),
            validator: (v) =>
                v == null || v.isEmpty ? 'name_required'.tr() : null,
          ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
          SizedBox(height: 14.h),
          AppTextField(
            label: 'email'.tr(),
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            prefixIcon:
                Icon(Icons.email_outlined, color: AppColors.textSecondary),
            validator: (v) {
              if (v == null || v.isEmpty) return 'email_required'.tr();
              if (!v.contains('@')) return 'email_valid'.tr();
              return null;
            },
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
          SizedBox(height: 14.h),
          AppTextField(
            label: 'password'.tr(),
            controller: _passCtrl,
            isPassword: true,
            prefixIcon:
                Icon(Icons.lock_outline, color: AppColors.textSecondary),
            validator: (v) {
              if (v == null || v.isEmpty) return 'password_required'.tr();
              if (v.length < 8) return 'password_min'.tr();
              return null;
            },
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          SizedBox(height: 14.h),
          AppTextField(
            label: 'confirm_password'.tr(),
            controller: _confirmCtrl,
            isPassword: true,
            prefixIcon:
                Icon(Icons.lock_outline, color: AppColors.textSecondary),
            validator: (v) {
              if (v == null || v.isEmpty)
                return 'confirm_password_required'.tr();
              if (v != _passCtrl.text) return 'passwords_no_match'.tr();
              return null;
            },
          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          SizedBox(height: 32.h),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) => AppButton(
              text: 'create_account_btn'.tr(),
              isLoading: state is RegisterLoading,
              onTap: _submit,
            ).animate().fadeIn(delay: 500.ms),
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<RegisterCubit>().register(
            name: _nameCtrl.text.trim(),
            email: _emailCtrl.text.trim(),
            password: _passCtrl.text,
            passwordConfirmation: _confirmCtrl.text,
          );
    }
  }
}
