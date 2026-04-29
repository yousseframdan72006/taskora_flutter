import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../cubit/edit_profile_cubit.dart';
import '../cubit/edit_profile_state.dart';
import '../../my_profile/cubit/my_profile_cubit.dart';
import '../../workspace_dashboard/cubit/workspace_dashboard_cubit.dart';

class EditProfileScreen extends StatefulWidget {
  final String currentName;
  final String currentEmail;

  const EditProfileScreen({
    super.key,
    required this.currentName,
    required this.currentEmail,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  final TextEditingController _passCtrl = TextEditingController();


  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.currentName);
    _emailCtrl = TextEditingController(text: widget.currentEmail);
  }



  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EditProfileCubit>(),
      child: BlocListener<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state is EditProfileSuccess) {
            AppSnackBar.showSuccess(context, 'profile_updated'.tr());
            getIt<MyProfileCubit>().load();
            getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
            context.pop();
          } else if (state is EditProfileFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(
            title: Text('edit_profile'.tr(), style: AppTextStyles.h2),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 32.h),
                  AppTextField(
                    label: 'full_name'.tr(),
                    controller: _nameCtrl,
                    prefixIcon: const Icon(Icons.person_outline),
                    validator: (v) => v == null || v.isEmpty ? 'name_required'.tr() : null,
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'email'.tr(),
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'email_required'.tr();
                      if (!v.contains('@')) return 'email_valid'.tr();
                      return null;
                    },
                  ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.1),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'new_password_optional'.tr(),
                    controller: _passCtrl,
                    isPassword: true,
                    prefixIcon: const Icon(Icons.lock_outline),
                    validator: (v) {
                      if (v != null && v.isNotEmpty && v.length < 8) {
                        return 'password_min'.tr();
                      }
                      return null;
                    },
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                  SizedBox(height: 48.h),
                  BlocBuilder<EditProfileCubit, EditProfileState>(
                    builder: (context, state) => AppButton(
                      text: 'save_changes'.tr(),
                      isLoading: state is EditProfileLoading,
                      onTap: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.read<EditProfileCubit>().update(
                                name: _nameCtrl.text.trim(),
                                email: _emailCtrl.text.trim(),
                                password: _passCtrl.text,
                              );
                        }
                      },
                    ).animate().fadeIn(delay: 300.ms),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
