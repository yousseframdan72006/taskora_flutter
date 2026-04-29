import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/models/task_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_button.dart';
import '../../update_task/data/repo/update_task_repo.dart';
import '../cubit/task_details_cubit.dart';
import '../cubit/task_details_state.dart';
import '../../tasks_list/cubit/tasks_list_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../workspace_dashboard/cubit/workspace_dashboard_cubit.dart';

class TaskDetailsScreen extends StatelessWidget {
  final String taskId;
  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaskDetailsCubit>()..load(taskId),
      child: _TaskDetailsView(taskId: taskId),
    );
  }
}

class _TaskDetailsView extends StatefulWidget {
  final String taskId;
  const _TaskDetailsView({required this.taskId});

  @override
  State<_TaskDetailsView> createState() => _TaskDetailsViewState();
}

class _TaskDetailsViewState extends State<_TaskDetailsView> {
  String _role = 'member';
  String _userId = '';

  @override
  void initState() {
    super.initState();
    _checkRole();
  }

  Future<void> _checkRole() async {
    final role = await SharedPrefHelper.getUserRole();
    final userId = await SharedPrefHelper.getUserId();
    if (mounted) {
      setState(() {
        _role = role;
        _userId = userId ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = _role == 'admin' || _role == 'owner';
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(
        title: Text('task_details'.tr(), style: AppTextStyles.h2),
        actions: [
          BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
            builder: (context, state) {
              if (state is TaskDetailsSuccess && isAdmin) {
                return PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert),
                  color: AppColors.card,
                  onSelected: (val) {
                    if (val == 'edit') {
                      context.push(Routes.updateTask, arguments: state.task).then((_) {
                        if (!context.mounted) return;
                        context.read<TaskDetailsCubit>().load(state.task.id);
                        getIt<TasksListCubit>().load(projectId: state.task.projectId, forceRefresh: true);
                        getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
                      });
                    } else if (val == 'assign') {
                      context.push(Routes.assignTask, arguments: state.task.id).then((_) {
                        if (!context.mounted) return;
                        context.read<TaskDetailsCubit>().load(state.task.id);
                        getIt<TasksListCubit>().load(projectId: state.task.projectId, forceRefresh: true);
                        getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
                      });
                    } else if (val == 'delete') {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: AppColors.card,
                          title: Text('delete_task'.tr(), style: AppTextStyles.h3),
                          content: Text('are_you_sure_delete_task'.tr(), style: AppTextStyles.bodyMedium),
                          actions: [
                            TextButton(onPressed: () => ctx.pop(), child: Text('cancel'.tr(), style: AppTextStyles.bodyMedium)),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
                              onPressed: () {
                                ctx.pop();
                                getIt<TasksListCubit>().delete(state.task.id);
                                context.pop();
                              },
                              child: Text('delete'.tr()),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(value: 'edit', child: Text('edit_task'.tr())),
                    PopupMenuItem(value: 'assign', child: Text('assign_member'.tr())),
                    PopupMenuItem(value: 'delete', child: Text('delete_task'.tr(), style: const TextStyle(color: Colors.red))),
                  ],
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
        builder: (context, state) => switch (state) {
          TaskDetailsLoading() => const ShimmerList(itemCount: 3),
          TaskDetailsFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<TaskDetailsCubit>()
                  .load(widget.taskId)), 
          TaskDetailsSuccess(:final task) => _buildContent(context, task, isAdmin),
          _ => const SizedBox(),
        },
      ),

    );
  }

  Widget _buildContent(BuildContext context, TaskModel task, bool isAdmin) {
    final isAssigned = task.assignees.any((u) => u.id == _userId);
    final canPerformTask = !isAdmin || isAssigned;

    return RefreshIndicator(
      onRefresh: () => context.read<TaskDetailsCubit>().load(task.id),
      child: ListView(
        padding: EdgeInsets.all(24.w),
        children: [
          Text(task.title, style: AppTextStyles.display.copyWith(fontSize: 26.sp))
              .animate().fadeIn().slideX(begin: -0.1),
          
          if (canPerformTask) ...[
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppButton(
                width: double.infinity,
                height: 48.h,
                onTap: () async {
                  if (task.status == 'todo') {
                    _startTask(context, task);
                  } else {
                    _showReportDialog(context, task);
                  }
                },
                leadingIcon: Icon(
                  task.status == 'todo' ? Icons.play_arrow_rounded : (task.status == 'done' ? Icons.edit_document : Icons.check_circle_outline), 
                  size: 20, 
                  color: Colors.white
                ),
                text: task.status == 'todo' ? 'start_task'.tr() : (task.status == 'done' ? 'edit_report'.tr() : 'mark_as_done'.tr()),
                color: task.status == 'todo' ? AppColors.info : AppColors.success,
              ),
            ),
          ],
          SizedBox(height: 16.h),
          Row(
            children: [
              _PriorityBadge(priority: task.priority),
              SizedBox(width: 12.w),
              _StatusBadge(status: task.status),
            ],
          ).animate().fadeIn(delay: 50.ms),
          
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_month, color: AppColors.primary, size: 20.sp),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('due_date'.tr(), style: AppTextStyles.caption),
                    Text(task.dueDate?.formattedDate ?? 'not_set'.tr(), style: AppTextStyles.labelLarge),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(delay: 100.ms),

          if (task.description != null && task.description!.isNotEmpty) ...[
            SizedBox(height: 24.h),
            Text('description'.tr(), style: AppTextStyles.h3),
            SizedBox(height: 8.h),
            Text(task.description!,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.5)),
          ],

          if (task.reportText != null && task.reportText!.isNotEmpty) ...[
            SizedBox(height: 24.h),
            Text('submission_report'.tr(), style: AppTextStyles.h3),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.reportText!, style: AppTextStyles.bodyMedium),
                  if (task.reportFileUrl != null && task.reportFileUrl!.isNotEmpty) ...[
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Icon(Icons.attach_file, size: 16.sp, color: AppColors.primary),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            task.reportFileUrl!,
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary, decoration: TextDecoration.underline),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
          
          SizedBox(height: 32.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${'assign_users'.tr()} (${task.assignees.length})', style: AppTextStyles.h3),
              if (isAdmin)
                TextButton.icon(
                  onPressed: () => context.push(Routes.assignTask, arguments: task.id).then((_) {
                    if (!context.mounted) return;
                    context.read<TaskDetailsCubit>().load(task.id);
                    getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
                  }),
                  icon: const Icon(Icons.person_add_alt_1, size: 18),
                  label: Text('add'.tr()),
                )
            ],
          ).animate().fadeIn(delay: 200.ms),
          
          SizedBox(height: 12.h),
          if (task.assignees.isEmpty)
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.bgSurface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Text('no_assignees_yet'.tr(),
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint)),
            )
          else
            ...task.assignees.asMap().entries.map((e) => Container(
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.bgSurface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16.r,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    child: Text(e.value.name[0].toUpperCase(),
                        style: TextStyle(color: AppColors.primary, fontSize: 14.sp, fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(child: Text(e.value.name, style: AppTextStyles.bodyMedium)),
                  Text('role_${e.value.role ?? 'member'}'.tr(), style: AppTextStyles.caption.copyWith(color: AppColors.info)),
                  if (isAdmin)
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: AppColors.error),
                      onPressed: () async {
                        await context.read<TaskDetailsCubit>().removeAssignee(task.id, e.value.id);
                        getIt<TasksListCubit>().load(projectId: task.projectId, forceRefresh: true);
                      },
                    ),
                ],
              ),
            ).animate().fadeIn(delay: Duration(milliseconds: 300 + (e.key * 50))).slideX(begin: 0.1)),
            
            SizedBox(height: 80.h), 
        ],
      ),
    );
  }

  void _startTask(BuildContext context, TaskModel task) async {
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (_) => const Center(child: LoadingWidget(size: 32)),
    );
    
    final result = await getIt<UpdateTaskRepo>().update(task.id, status: 'in_progress');
    
    if (context.mounted) {
      Navigator.pop(context); // close dialog
      if (result is ApiSuccess<TaskModel>) {
        AppSnackBar.showSuccess(context, 'task_started'.tr());
        context.read<TaskDetailsCubit>().load(task.id);
        getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
        getIt<TasksListCubit>().load(projectId: task.projectId, forceRefresh: true);
      } else if (result is ApiFailure<TaskModel>) {
        AppSnackBar.showError(context, result.message);
      }
    }
  }

  void _showReportDialog(BuildContext context, TaskModel task) {
    final reportCtrl = TextEditingController(text: task.reportText);
    final fileUrlCtrl = TextEditingController(text: task.reportFileUrl);
    final isDone = task.status == 'done';
    
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.card,
        title: Text(isDone ? 'edit_report'.tr() : 'submission_report'.tr(), style: AppTextStyles.h3),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: reportCtrl,
                maxLines: 4,
                style: AppTextStyles.bodyMedium,
                decoration: InputDecoration(
                  labelText: 'report_details'.tr(),
                  hintText: 'what_did_you_achieve'.tr(),
                  filled: true,
                  fillColor: AppColors.bgSurface,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: fileUrlCtrl,
                style: AppTextStyles.bodyMedium,
                decoration: InputDecoration(
                  labelText: 'attachment_url_optional'.tr(),
                  hintText: 'https://...',
                  filled: true,
                  fillColor: AppColors.bgSurface,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('cancel'.tr(), style: AppTextStyles.bodyMedium),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.success, 
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              _submitReport(context, task, reportCtrl.text, fileUrlCtrl.text);
            },
            child: Text(isDone ? 'update'.tr() : 'submit_and_mark_done'.tr()),
          ),
        ],
      ),
    );
  }

  void _submitReport(BuildContext context, TaskModel task, String reportText, String fileUrl) async {
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (_) => const Center(child: LoadingWidget(size: 32)),
    );
    
    final result = await getIt<UpdateTaskRepo>().update(
      task.id, 
      status: 'done',
      reportText: reportText,
      reportFileUrl: fileUrl,
    );
    
    if (context.mounted) {
      Navigator.pop(context); // close dialog
      if (result is ApiSuccess<TaskModel>) {
        AppSnackBar.showSuccess(context, 'report_submitted'.tr());
        context.read<TaskDetailsCubit>().load(task.id);
        getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
        getIt<TasksListCubit>().load(projectId: task.projectId, forceRefresh: true);
      } else if (result is ApiFailure<TaskModel>) {
        AppSnackBar.showError(context, result.message);
      }
    }
  }
}

// Reuse similar badges or extract them later
class _PriorityBadge extends StatelessWidget {
  final String priority;
  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority.toLowerCase()) {
      case 'high': color = AppColors.error; break;
      case 'medium': color = AppColors.warning; break;
      default: color = AppColors.info;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_rounded, color: color, size: 14.sp),
          SizedBox(width: 6.w),
          Text('priority_${priority.toLowerCase()}'.tr(), style: TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status.toLowerCase()) {
      case 'done': color = AppColors.success; break;
      case 'in_progress': color = AppColors.warning; break;
      case 'pending': color = AppColors.textSecondary; break;
      default: color = AppColors.primary;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(status.tr(), style: TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.bold)),
    );
  }
}
