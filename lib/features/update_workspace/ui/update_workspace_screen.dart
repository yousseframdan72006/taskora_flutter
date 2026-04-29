import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/models/workspace_model.dart';
import '../cubit/update_workspace_cubit.dart';
import '../cubit/update_workspace_state.dart';

class UpdateWorkspaceScreen extends StatefulWidget {
  const UpdateWorkspaceScreen({super.key});
  @override
  State<UpdateWorkspaceScreen> createState() => _UpdateWorkspaceScreenState();
}

class _UpdateWorkspaceScreenState extends State<UpdateWorkspaceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();

  @override
  void dispose() { _nameCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UpdateWorkspaceCubit>(),
      child: BlocListener<UpdateWorkspaceCubit, UpdateWorkspaceState>(
        listener: (context, state) {
          if (state is UpdateWorkspaceSuccess) {
            AppSnackBar.showSuccess(context, 'workspace_updated'.tr());
            context.pop();
          } else if (state is UpdateWorkspaceFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(title: Text('update_workspace'.tr(), style: AppTextStyles.h2)),
          body: Padding(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextField(
                    label: 'workspace_name'.tr(),
                    controller: _nameCtrl,
                    prefixIcon: Icon(Icons.business_outlined,
                        color: AppColors.textSecondary),
                    validator: (v) => v == null || v.isEmpty
                        ? 'name_required'.tr() : null,
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                  SizedBox(height: 32.h),
                  BlocBuilder<UpdateWorkspaceCubit, UpdateWorkspaceState>(
                    builder: (context, state) => AppButton(
                      text: 'update_workspace'.tr(),
                      isLoading: state is UpdateWorkspaceLoading,
                      onTap: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.read<UpdateWorkspaceCubit>()
                              .update(_nameCtrl.text.trim());
                        }
                      },
                    ).animate().fadeIn(delay: 200.ms),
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