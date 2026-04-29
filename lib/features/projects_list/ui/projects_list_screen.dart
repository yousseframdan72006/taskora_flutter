import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../cubit/projects_list_cubit.dart';
import '../cubit/projects_list_state.dart';
import 'widgets/projects_empty_state.dart';
import 'widgets/projects_list_content.dart';

class ProjectsListScreen extends StatelessWidget {
  const ProjectsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ProjectsListView();
  }
}

class _ProjectsListView extends StatefulWidget {
  const _ProjectsListView();

  @override
  State<_ProjectsListView> createState() => _ProjectsListViewState();
}

class _ProjectsListViewState extends State<_ProjectsListView> {
  String _role = 'member';

  @override
  void initState() {
    super.initState();
    _checkRole();
  }

  Future<void> _checkRole() async {
    final role = await SharedPrefHelper.getUserRole();
    if (mounted) setState(() => _role = role);
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = _role == 'admin' || _role == 'owner';
    return Scaffold(
        backgroundColor: AppColors.bgBase,
        appBar: AppBar(
          title: Text('projects'.tr(), style: AppTextStyles.h2),
          actions: [
            if (isAdmin)
              IconButton(
                icon: const Icon(Icons.add_circle_outline_rounded),
                color: AppColors.primary,
                onPressed: () => context.push(Routes.createProject).then((_) {
                  if (!context.mounted) return;
                  context.read<ProjectsListCubit>().load(forceRefresh: true);
                }),
              ),
          ],
        ),
        body: BlocProvider.value(
          value: getIt<ProjectsListCubit>()..load(),
          child: BlocBuilder<ProjectsListCubit, ProjectsListState>(
            builder: (context, state) => switch (state) {
              ProjectsListLoading() =>
                const ShimmerList(itemCount: 5, itemHeight: 120),
              ProjectsListFailure(:final message) => AppErrorWidget(
                  message: message,
                  onRetry: () => context
                      .read<ProjectsListCubit>()
                      .load(forceRefresh: true)),
              ProjectsListSuccess(:final projects) => projects.isEmpty
                  ? ProjectsEmptyState(isAdmin: isAdmin)
                  : ProjectsListContent(projects: projects),
              _ => const SizedBox(),
            },
          ),
        ));
  }
}
