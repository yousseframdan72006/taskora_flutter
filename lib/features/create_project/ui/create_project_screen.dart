import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:taskora/features/projects_list/cubit/projects_list_cubit.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/create_project_cubit.dart';
import '../cubit/create_project_state.dart';
import 'widgets/create_project_form_fields.dart';
import 'widgets/create_project_date_picker.dart';
import 'widgets/create_project_submit_button.dart';

class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});
  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  DateTime? _dueDate;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 1)),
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
      create: (_) => getIt<CreateProjectCubit>(),
      child: Builder(builder: (ctx) {
        return BlocListener<CreateProjectCubit, CreateProjectState>(
          listener: (context, state) {
            if (state is CreateProjectSuccess) {
              AppSnackBar.showSuccess(context, 'project_created'.tr());
              getIt<ProjectsListCubit>().addProject(state.project);
              context.pop();
            } else if (state is CreateProjectFailure) {
              AppSnackBar.showError(context, state.message);
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.bgBase,
            appBar: AppBar(
              backgroundColor: AppColors.bgBase,
              title: Text('create_project'.tr(), style: AppTextStyles.h2),
              leading: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8.h),
                      CreateProjectFormFields(
                        nameCtrl: _nameCtrl,
                        descCtrl: _descCtrl,
                      ),
                      SizedBox(height: 24.h),
                      Text('due_date'.tr(), style: AppTextStyles.labelLarge)
                          .animate()
                          .fadeIn(delay: 400.ms),
                      SizedBox(height: 12.h),
                      CreateProjectDatePicker(
                        dueDate: _dueDate,
                        onTap: () => _selectDueDate(ctx),
                      ).animate().fadeIn(delay: 450.ms),
                      SizedBox(height: 40.h),
                      CreateProjectSubmitButton(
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
      ctx.read<CreateProjectCubit>().create(
            name: _nameCtrl.text.trim(),
            description: _descCtrl.text.trim(),
            dueDate:
                '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}',
          );
    }
  }
}
