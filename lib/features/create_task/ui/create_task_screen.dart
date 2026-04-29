import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/widgets/app_widgets.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/models/project_model.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../projects_list/data/repo/projects_list_repo.dart';
import '../../workspace_members/data/repo/workspace_members_repo.dart';
import '../../tasks_list/cubit/tasks_list_cubit.dart';
import '../../workspace_dashboard/cubit/workspace_dashboard_cubit.dart';
import '../cubit/create_task_cubit.dart';
import '../cubit/create_task_state.dart';
import 'widgets/task_project_dropdown.dart';
import 'widgets/task_form_fields.dart';
import 'widgets/task_assignees_selector.dart';
import 'widgets/task_date_picker.dart';
import 'widgets/task_submit_button.dart';

class CreateTaskScreen extends StatefulWidget {
  final String? projectId;
  const CreateTaskScreen({super.key, this.projectId});
  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  String _status = 'todo';
  String _priority = 'medium';
  DateTime? _dueDate;

  bool _isLoadingData = true;
  List<ProjectModel> _projects = [];
  List<UserModel> _members = [];

  ProjectModel? _selectedProject;
  final List<String> _selectedAssignees = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final projectsResult = await getIt<ProjectsListRepo>().getAll();
    final membersResult = await getIt<WorkspaceMembersRepo>().getMembers();

    if (mounted) {
      setState(() {
        if (projectsResult is ApiSuccess<List<ProjectModel>>) {
          _projects = projectsResult.data;
          if (widget.projectId != null) {
            try {
              _selectedProject =
                  _projects.firstWhere((p) => p.id == widget.projectId);
            } catch (_) {}
          }
        }
        if (membersResult is ApiSuccess<List<UserModel>>) {
          _members = membersResult.data;
        }
        _isLoadingData = false;
      });
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.primary,
            surface: AppColors.card,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CreateTaskCubit>(),
      child: Builder(builder: (ctx) {
        return BlocListener<CreateTaskCubit, CreateTaskState>(
          listener: (context, state) {
            if (state is CreateTaskSuccess) {
              AppSnackBar.showSuccess(context, 'task_created'.tr());
              getIt<TasksListCubit>().addTask(state.task);
              getIt<WorkspaceDashboardCubit>().load(forceRefresh: true);
              context.pop();
            } else if (state is CreateTaskFailure) {
              AppSnackBar.showError(context, state.message);
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.bgBase,
            appBar: AppBar(
              backgroundColor: AppColors.bgBase,
              title: Text('create_task'.tr(), style: AppTextStyles.h2),
              leading: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              ),
            ),
            body: SafeArea(
              child: _isLoadingData
                  ? Center(child: const LoadingWidget(size: 40))
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(24.w),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8.h),
                            TaskProjectDropdown(
                              selectedProject: _selectedProject,
                              projects: _projects,
                              onChanged: (v) =>
                                  setState(() => _selectedProject = v),
                            ),
                            SizedBox(height: 16.h),
                            TaskFormFields(
                              titleCtrl: _titleCtrl,
                              descCtrl: _descCtrl,
                              priority: _priority,
                              onPriorityChanged: (v) =>
                                  setState(() => _priority = v!),
                            ),
                            SizedBox(height: 24.h),
                            TaskAssigneesSelector(
                              members: _members,
                              selectedAssignees: _selectedAssignees,
                              onSelected: (id, val) {
                                setState(() {
                                  if (val) {
                                    _selectedAssignees.add(id);
                                  } else {
                                    _selectedAssignees.remove(id);
                                  }
                                });
                              },
                            ),
                            SizedBox(height: 24.h),
                            TaskDatePicker(
                              dueDate: _dueDate,
                              onTap: () => _selectDueDate(ctx),
                            ),
                            SizedBox(height: 40.h),
                            TaskSubmitButton(
                              onTap: () => _submit(ctx),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        );
      }),
    );
  }

  void _submit(BuildContext ctx) {
    if (_formKey.currentState?.validate() ?? false) {
      if (_dueDate == null) {
        AppSnackBar.showWarning(ctx, 'please_select_due_date'.tr());
        return;
      }
      ctx.read<CreateTaskCubit>().create(
            title: _titleCtrl.text.trim(),
            description: _descCtrl.text.trim(),
            status: _status,
            priority: _priority,
            dueDate:
                '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}',
            projectId: _selectedProject!.id,
            assignees: _selectedAssignees,
          );
    }
  }
}
