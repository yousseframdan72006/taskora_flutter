import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../cubit/create_project_cubit.dart';
import '../../cubit/create_project_state.dart';

class CreateProjectSubmitButton extends StatelessWidget {
  final VoidCallback onTap;

  const CreateProjectSubmitButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateProjectCubit, CreateProjectState>(
      builder: (context, state) => AppButton(
        text: 'create_project'.tr(),
        isLoading: state is CreateProjectLoading,
        onTap: onTap,
      ).animate().fadeIn(delay: 500.ms),
    );
  }
}
