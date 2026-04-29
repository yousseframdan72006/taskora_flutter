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
import '../../../../core/models/project_model.dart';
import '../cubit/project_details_cubit.dart';
import '../cubit/project_details_state.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../projects_list/cubit/projects_list_cubit.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final String projectId;
  const ProjectDetailsScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProjectDetailsCubit>()..load(projectId),
      child: _ProjectDetailsView(projectId: projectId),
    );
  }
}

class _ProjectDetailsView extends StatefulWidget {
  final String projectId;
  const _ProjectDetailsView({required this.projectId});

  @override
  State<_ProjectDetailsView> createState() => _ProjectDetailsViewState();
}

class _ProjectDetailsViewState extends State<_ProjectDetailsView> {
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
        title: Text('project_details'.tr(), style: AppTextStyles.h2),
        actions: [
          BlocBuilder<ProjectDetailsCubit, ProjectDetailsState>(
            builder: (context, state) {
              if (state is ProjectDetailsSuccess && isAdmin) {
                return PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: AppColors.textPrimary),
                  color: AppColors.card,
                  onSelected: (val) {
                    if (val == 'edit') {
                      context.push(Routes.updateProject, arguments: state.project).then((_) {
                        if (!context.mounted) return;
                        context.read<ProjectDetailsCubit>().load(state.project.id);
                        getIt<ProjectsListCubit>().load(forceRefresh: true);
                      });
                    } else if (val == 'assign') {
                      context.push(Routes.assignProjectUsers, arguments: state.project.id).then((_) {
                        if (!context.mounted) return;
                        context.read<ProjectDetailsCubit>().load(state.project.id);
                        getIt<ProjectsListCubit>().load(forceRefresh: true);
                      });
                    } else if (val == 'delete') {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: AppColors.card,
                          title: Text('delete_project'.tr(), style: AppTextStyles.h3),
                          content: Text('are_you_sure_delete_project'.tr(), style: AppTextStyles.bodyMedium),
                          actions: [
                            TextButton(onPressed: () => ctx.pop(), child: Text('cancel'.tr(), style: AppTextStyles.bodyMedium)),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
                              onPressed: () {
                                ctx.pop();
                                getIt<ProjectsListCubit>().delete(state.project.id);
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
                    PopupMenuItem(value: 'edit', child: Text('edit_project'.tr())),
                    PopupMenuItem(value: 'assign', child: Text('assign_members'.tr())),
                    PopupMenuItem(value: 'delete', child: Text('delete_project'.tr(), style: const TextStyle(color: Colors.red))),
                  ],
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocBuilder<ProjectDetailsCubit, ProjectDetailsState>(
        builder: (context, state) => switch (state) {
          ProjectDetailsLoading() => const ShimmerList(itemCount: 4),
          ProjectDetailsFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<ProjectDetailsCubit>()
                  .load(widget.projectId)),
          ProjectDetailsSuccess(:final project) => _buildContent(context, project, isAdmin),
          _ => const SizedBox(),
        },
      ),
      floatingActionButton: BlocBuilder<ProjectDetailsCubit, ProjectDetailsState>(
        builder: (context, state) {
          if (state is ProjectDetailsSuccess) {
            return FloatingActionButton.extended(
              onPressed: () => context.push(Routes.tasksList, arguments: state.project.id),
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.task_alt, color: Colors.white),
              label: Text('view_tasks'.tr(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ).animate().slideY(begin: 1.0).fadeIn();
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, ProjectModel project, bool isAdmin) {
    return RefreshIndicator(
      onRefresh: () => context.read<ProjectDetailsCubit>().load(project.id),
      child: ListView(
        padding: EdgeInsets.all(24.w),
        children: [
          Text(project.name, style: AppTextStyles.display.copyWith(fontSize: 28.sp))
              .animate().fadeIn().slideX(begin: -0.1),
          SizedBox(height: 12.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: (project.isActive ? AppColors.info : AppColors.success)
                      .withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  'project_status_${project.status}'.tr(),
                  style: TextStyle(
                    color: project.isActive ? AppColors.info : AppColors.success,
                    fontSize: 12.sp, fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              if (project.dueDate != null) ...[
                Icon(Icons.calendar_month, size: 16.sp, color: AppColors.textSecondary),
                SizedBox(width: 6.w),
                Text('${'due'.tr()}: ${project.dueDate!.formattedDate}', style: AppTextStyles.labelMedium),
              ]
            ],
          ).animate().fadeIn(delay: 100.ms),
          
          if (project.description != null && project.description!.isNotEmpty) ...[
            SizedBox(height: 24.h),
            Text('description'.tr(), style: AppTextStyles.h3),
            SizedBox(height: 8.h),
            Text(project.description!,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.5)),
          ],
          
          if (project.progress != null) ...[
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('progress'.tr(), style: AppTextStyles.h3),
                Text('${project.progress}%', style: AppTextStyles.h3.copyWith(color: AppColors.primary)),
              ],
            ),
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: LinearProgressIndicator(
                value: project.progress! / 100,
                backgroundColor: AppColors.borderLight,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 8.h,
              ),
            ),
          ],
          
          SizedBox(height: 32.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${'team_members'.tr()} (${project.members.length})', style: AppTextStyles.h3),
              if (isAdmin)
                TextButton.icon(
                  onPressed: () => context.push(Routes.assignProjectUsers, arguments: project.id).then((_) {
                    if (!context.mounted) return;
                    context.read<ProjectDetailsCubit>().load(project.id);
                  }),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text('add'.tr()),
                )
            ],
          ).animate().fadeIn(delay: 200.ms),
          
          SizedBox(height: 12.h),
          if (project.members.isEmpty)
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.bgSurface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Text('no_members_assigned_yet'.tr(),
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint)),
            )
          else
            ...project.members.asMap().entries.map((e) => Container(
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
                    backgroundColor: AppColors.secondary.withValues(alpha: 0.2),
                    child: Text(e.value.name[0].toUpperCase(),
                        style: TextStyle(color: AppColors.secondary, fontSize: 14.sp, fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(child: Text(e.value.name, style: AppTextStyles.bodyMedium)),
                  Text('role_${e.value.role ?? 'member'}'.tr(), style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
                  if (isAdmin)
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: AppColors.error),
                      onPressed: () async {
                        await context.read<ProjectDetailsCubit>().removeMember(project.id, e.value.id);
                        getIt<ProjectsListCubit>().load(forceRefresh: true);
                      },
                    ),
                ],
              ),
            ).animate().fadeIn(delay: Duration(milliseconds: 300 + (e.key * 50))).slideX(begin: 0.1)),
            
          SizedBox(height: 80.h), // padding for FAB
        ],
      ),
    );
  }
}
