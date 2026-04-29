import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/models/project_model.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../cubit/projects_list_cubit.dart';
import 'project_card.dart';

class ProjectsListContent extends StatelessWidget {
  final List<ProjectModel> projects;
  const ProjectsListContent({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.card,
      onRefresh: () =>
          context.read<ProjectsListCubit>().load(forceRefresh: true),
      child: ListView.builder(
        padding: EdgeInsets.all(20.w),
        itemCount: projects.length,
        itemBuilder: (_, i) => ProjectCard(project: projects[i])
            .animate()
            .fadeIn(delay: Duration(milliseconds: i * 80))
            .slideY(begin: 0.2),
      ),
    );
  }
}
