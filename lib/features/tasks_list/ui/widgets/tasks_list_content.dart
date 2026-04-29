import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/models/task_model.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../cubit/tasks_list_cubit.dart';
import 'task_card.dart';

class TasksListContent extends StatelessWidget {
  final List<TaskModel> tasks;
  final String? projectId;
  const TasksListContent({super.key, required this.tasks, this.projectId});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.card,
      onRefresh: () => context
          .read<TasksListCubit>()
          .load(projectId: projectId, forceRefresh: true),
      child: ListView.builder(
        padding: EdgeInsets.all(20.w),
        itemCount: tasks.length,
        itemBuilder: (_, i) => TaskCard(task: tasks[i])
            .animate()
            .fadeIn(delay: Duration(milliseconds: i * 80))
            .slideY(begin: 0.2),
      ),
    );
  }
}
