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
import '../cubit/tasks_list_cubit.dart';
import '../cubit/tasks_list_state.dart';
import 'widgets/tasks_empty_state.dart';
import 'widgets/tasks_list_content.dart';

class TasksListScreen extends StatelessWidget {
  final String? projectId; // optional, to fetch tasks for a specific project
  const TasksListScreen({super.key, this.projectId});

  @override
  Widget build(BuildContext context) {
    return _TasksListView(projectId: projectId);
  }
}

class _TasksListView extends StatefulWidget {
  final String? projectId;
  const _TasksListView({this.projectId});

  @override
  State<_TasksListView> createState() => _TasksListViewState();
}

class _TasksListViewState extends State<_TasksListView> {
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
          title: Text('tasks'.tr(), style: AppTextStyles.h2),
          actions: [
            if (isAdmin)
              IconButton(
                icon: const Icon(Icons.add_task_rounded),
                color: AppColors.primary,
                onPressed: () => context.push(Routes.createTask).then((_) {
                  if (!context.mounted) return;
                  context
                      .read<TasksListCubit>()
                      .load(projectId: widget.projectId, forceRefresh: true);
                }),
              ),
          ],
        ),
        body: BlocProvider.value(
          value: getIt<TasksListCubit>()..load(projectId: widget.projectId),
          child: BlocBuilder<TasksListCubit, TasksListState>(
            builder: (context, state) => switch (state) {
              TasksListLoading() =>
                const ShimmerList(itemCount: 6, itemHeight: 100),
              TasksListFailure(:final message) => AppErrorWidget(
                  message: message,
                  onRetry: () => context
                      .read<TasksListCubit>()
                      .load(projectId: widget.projectId, forceRefresh: true)),
              TasksListSuccess(:final tasks) => tasks.isEmpty
                  ? TasksEmptyState(isAdmin: isAdmin, projectId: widget.projectId)
                  : TasksListContent(tasks: tasks, projectId: widget.projectId),
              _ => const SizedBox(),
            },
          ),
        ));
  }
}
