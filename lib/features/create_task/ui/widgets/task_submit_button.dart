import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../cubit/create_task_cubit.dart';
import '../../cubit/create_task_state.dart';

class TaskSubmitButton extends StatelessWidget {
  final VoidCallback onTap;

  const TaskSubmitButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateTaskCubit, CreateTaskState>(
      builder: (context, state) => AppButton(
        text: 'create_task'.tr(),
        isLoading: state is CreateTaskLoading,
        onTap: onTap,
      ).animate().fadeIn(delay: 300.ms),
    );
  }
}
