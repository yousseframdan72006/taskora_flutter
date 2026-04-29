import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/widgets/app_widgets.dart';
import '../../cubit/tasks_list_cubit.dart';

class TasksEmptyState extends StatelessWidget {
  final bool isAdmin;
  final String? projectId;
  const TasksEmptyState({super.key, required this.isAdmin, this.projectId});

  @override
  Widget build(BuildContext context) {
    return EmptyWidget(
      title: 'no_tasks_title'.tr(),
      subtitle: isAdmin
          ? 'no_tasks_admin'.tr()
          : 'no_tasks_member'.tr(),
      icon: Icons.task_rounded,
      actionText: isAdmin ? 'create_task'.tr() : null,
      onAction: isAdmin
          ? () => context.push(Routes.createTask).then((_) {
                if (!context.mounted) return;
                context
                    .read<TasksListCubit>()
                    .load(projectId: projectId, forceRefresh: true);
              })
          : null,
    );
  }
}
