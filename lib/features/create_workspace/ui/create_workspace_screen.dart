import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../cubit/create_workspace_cubit.dart';
import '../cubit/create_workspace_state.dart';
import 'widgets/create_workspace_header.dart';
import 'widgets/create_workspace_name_field.dart';
import 'widgets/create_workspace_submit_button.dart';
import 'widgets/create_workspace_invite_option.dart';

class CreateWorkspaceScreen extends StatefulWidget {
  const CreateWorkspaceScreen({super.key});
  @override
  State<CreateWorkspaceScreen> createState() => _CreateWorkspaceScreenState();
}

class _CreateWorkspaceScreenState extends State<CreateWorkspaceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CreateWorkspaceCubit>(),
      child: BlocListener<CreateWorkspaceCubit, CreateWorkspaceState>(
        listener: (context, state) {
          if (state is CreateWorkspaceSuccess) {
            resetAllDataCubits();
            AppSnackBar.showSuccess(context, 'workspace_created'.tr());
            context.pushAndRemoveUntil(Routes.workspaceDashboard);
          } else if (state is CreateWorkspaceFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 60.h),
                    const CreateWorkspaceHeader(),
                    SizedBox(height: 48.h),
                    CreateWorkspaceNameField(controller: _nameCtrl),
                    SizedBox(height: 32.h),
                    CreateWorkspaceSubmitButton(
                      formKey: _formKey,
                      nameController: _nameCtrl,
                    ),
                    SizedBox(height: 24.h),
                    const CreateWorkspaceInviteOption(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
