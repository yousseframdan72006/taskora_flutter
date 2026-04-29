import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/models/task_model.dart';
import '../cubit/update_task_cubit.dart';
import '../cubit/update_task_state.dart';

class UpdateTaskScreen extends StatefulWidget {
  final String taskId;
  const UpdateTaskScreen({super.key, required this.taskId});

  @override
  State<UpdateTaskScreen> createState() => _UpdateTaskScreenState();
}

class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _status = 'pending';
  String _priority = 'medium';
  DateTime? _dueDate;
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
    final isAdmin = _role == 'admin' || _role == 'owner';
    return BlocProvider(
      create: (_) => getIt<UpdateTaskCubit>(),
      child: BlocListener<UpdateTaskCubit, UpdateTaskState>(
        listener: (context, state) {
          if (state is UpdateTaskSuccess) {
            AppSnackBar.showSuccess(context, 'task_updated'.tr());
            context.pop();
          } else if (state is UpdateTaskFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar:
              AppBar(title: Text('update_task'.tr(), style: AppTextStyles.h2)),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    label: 'task_title_optional'.tr(),
                    controller: _titleCtrl,
                    readOnly: !isAdmin,
                  ).animate().fadeIn(delay: 50.ms).slideY(begin: 0.1),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'description_optional'.tr(),
                    controller: _descCtrl,
                    maxLines: 3,
                    readOnly: !isAdmin,
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('priority'.tr(),
                                style: AppTextStyles.labelLarge),
                            SizedBox(height: 8.h),
                            DropdownButtonFormField<String>(
                              initialValue: _priority,
                              dropdownColor: AppColors.card,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.bgSurface,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide.none),
                              ),
                              items: ['low', 'medium', 'high']
                                  .map((e) => DropdownMenuItem(
                                      value: e, child: Text('priority_$e'.tr())))
                                  .toList(),
                              onChanged: isAdmin
                                  ? (v) => setState(() => _priority = v!)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('status'.tr(),
                                style: AppTextStyles.labelLarge),
                            SizedBox(height: 8.h),
                            DropdownButtonFormField<String>(
                              initialValue: _status,
                              dropdownColor: AppColors.card,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.bgSurface,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide.none),
                              ),
                              items: ['pending', 'in_progress', 'done']
                                  .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e.tr())))
                                  .toList(),
                              onChanged: (v) => setState(() => _status = v!),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 150.ms),
                  SizedBox(height: 24.h),
                  Text('due_date_optional'.tr(), style: AppTextStyles.labelLarge)
                      .animate()
                      .fadeIn(delay: 200.ms),
                  SizedBox(height: 12.h),
                  _buildDatePicker(isAdmin).animate().fadeIn(delay: 250.ms),
                  SizedBox(height: 40.h),
                  BlocBuilder<UpdateTaskCubit, UpdateTaskState>(
                    builder: (context, state) => AppButton(
                      text: 'save_changes'.tr(),
                      isLoading: state is UpdateTaskLoading,
                      onTap: () => _submit(context),
                    ).animate().fadeIn(delay: 300.ms),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker(bool isAdmin) {
    return GestureDetector(
      onTap: isAdmin ? () => _selectDueDate(context) : null,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.bgSurface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined,
                color: AppColors.primary, size: 20.sp),
            SizedBox(width: 12.w),
            Text(
              _dueDate?.formatted ?? 'select_due_date'.tr(),
              style: AppTextStyles.bodyMedium.copyWith(
                color: _dueDate == null
                    ? AppColors.textHint
                    : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submit(BuildContext ctx) {
    final isAdmin = _role == 'admin' || _role == 'owner';
    if (isAdmin) {
      ctx.read<UpdateTaskCubit>().update(
            widget.taskId,
            title: _titleCtrl.text.trim().isNotEmpty
                ? _titleCtrl.text.trim()
                : null,
            description:
                _descCtrl.text.trim().isNotEmpty ? _descCtrl.text.trim() : null,
            status: _status,
            priority: _priority,
            dueDate: _dueDate != null
                ? '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}'
                : null,
          );
    } else {
      // Members can only update status
      ctx.read<UpdateTaskCubit>().update(
            widget.taskId,
            status: _status,
          );
    }
  }
}
