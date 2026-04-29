import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../cubit/create_workspace_cubit.dart';
import '../../cubit/create_workspace_state.dart';

class CreateWorkspaceSubmitButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;

  const CreateWorkspaceSubmitButton({
    super.key,
    required this.formKey,
    required this.nameController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateWorkspaceCubit, CreateWorkspaceState>(
      builder: (context, state) => AppButton(
        text: 'create_workspace'.tr(),
        isLoading: state is CreateWorkspaceLoading,
        onTap: () {
          if (formKey.currentState?.validate() ?? false) {
            context
                .read<CreateWorkspaceCubit>()
                .create(nameController.text.trim());
          }
        },
      ).animate().fadeIn(delay: 300.ms),
    );
  }
}
