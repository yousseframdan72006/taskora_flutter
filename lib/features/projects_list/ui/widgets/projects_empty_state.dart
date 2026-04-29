import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/widgets/app_widgets.dart';
import '../../cubit/projects_list_cubit.dart';

class ProjectsEmptyState extends StatelessWidget {
  final bool isAdmin;
  const ProjectsEmptyState({super.key, required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return EmptyWidget(
      title: 'no_projects_title'.tr(),
      subtitle: isAdmin
          ? 'no_projects_admin'.tr()
          : 'no_projects_member'.tr(),
      icon: Icons.folder_open_rounded,
      actionText: isAdmin ? 'create_project'.tr() : null,
      onAction: isAdmin
          ? () => context.push(Routes.createProject).then((_) {
                if (!context.mounted) return;
                context.read<ProjectsListCubit>().load(forceRefresh: true);
              })
          : null,
    );
  }
}
