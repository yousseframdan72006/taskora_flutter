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
import '../cubit/update_project_cubit.dart';
import '../cubit/update_project_state.dart';

class UpdateProjectScreen extends StatefulWidget {
  final String projectId;
  const UpdateProjectScreen({super.key, required this.projectId});

  @override
  State<UpdateProjectScreen> createState() => _UpdateProjectScreenState();
}

class _UpdateProjectScreenState extends State<UpdateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UpdateProjectCubit>(),
      child: BlocListener<UpdateProjectCubit, UpdateProjectState>(
        listener: (context, state) {
          if (state is UpdateProjectSuccess) {
            AppSnackBar.showSuccess(context, 'project_updated'.tr());
            context.pop();
          } else if (state is UpdateProjectFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(title: Text('update_project'.tr(), style: AppTextStyles.h2)),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    label: '${'project_name'.tr()} (${'optional'.tr()})',
                    controller: _nameCtrl,
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: '${'description'.tr()} (${'optional'.tr()})',
                    controller: _descCtrl,
                    maxLines: 4,
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                  SizedBox(height: 40.h),
                  BlocBuilder<UpdateProjectCubit, UpdateProjectState>(
                    builder: (context, state) => AppButton(
                      text: 'save_changes'.tr(),
                      isLoading: state is UpdateProjectLoading,
                      onTap: () {
                        context.read<UpdateProjectCubit>().update(
                          widget.projectId,
                          name: _nameCtrl.text.trim().isNotEmpty ? _nameCtrl.text.trim() : null,
                          description: _descCtrl.text.trim().isNotEmpty ? _descCtrl.text.trim() : null,
                        );
                      },
                    ).animate().fadeIn(delay: 400.ms),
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
