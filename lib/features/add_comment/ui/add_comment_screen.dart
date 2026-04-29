import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/add_comment_cubit.dart';
import '../cubit/add_comment_state.dart';

class AddCommentScreen extends StatefulWidget {
  final String taskId;
  const AddCommentScreen({super.key, required this.taskId});

  @override
  State<AddCommentScreen> createState() => _AddCommentScreenState();
}

class _AddCommentScreenState extends State<AddCommentScreen> {
  final _contentCtrl = TextEditingController();

  @override
  void dispose() {
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddCommentCubit>(),
      child: BlocListener<AddCommentCubit, AddCommentState>(
        listener: (context, state) {
          if (state is AddCommentSuccess) {
            AppSnackBar.showSuccess(context, 'comment_added'.tr());
            context.pop();
          } else if (state is AddCommentFailure) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgBase,
          appBar: AppBar(title: Text('add_comment'.tr(), style: AppTextStyles.h2)),
          body: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                AppTextField(
                  label: 'write_comment'.tr(),
                  controller: _contentCtrl,
                  maxLines: 5,
                ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
                SizedBox(height: 32.h),
                BlocBuilder<AddCommentCubit, AddCommentState>(
                  builder: (context, state) => AppButton(
                    text: 'add_comment'.tr(),
                    isLoading: state is AddCommentLoading,
                    onTap: () {
                      if (_contentCtrl.text.trim().isEmpty) {
                        AppSnackBar.showWarning(context, 'comment_empty'.tr());
                        return;
                      }
                      context.read<AddCommentCubit>().add(
                        widget.taskId,
                        _contentCtrl.text.trim(),
                      );
                    },
                  ).animate().fadeIn(delay: 200.ms),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
