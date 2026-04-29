import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:taskora/core/widgets/app_button.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/my_profile_cubit.dart';
import '../cubit/my_profile_state.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/profile_info.dart';
import 'widgets/profile_menu_tile.dart';
import 'widgets/profile_theme_tile.dart';
import 'widgets/profile_language_tile.dart';
import 'widgets/profile_logout_button.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MyProfileCubit>()..load(),
      child: const _MyProfileView(),
    );
  }
}

class _MyProfileView extends StatelessWidget {
  const _MyProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(title: Text('profile'.tr(), style: AppTextStyles.h2)),
      body: BlocBuilder<MyProfileCubit, MyProfileState>(
        builder: (context, state) => switch (state) {
          MyProfileLoading() =>
            const LoadingWidget(size: 40),
          MyProfileFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<MyProfileCubit>().load()),
          MyProfileSuccess(:final user) => ListView(
              padding: EdgeInsets.all(24.w),
              children: [
                ProfileAvatar(name: user.name),
                SizedBox(height: 24.h),
                ProfileInfo(
                  name: user.name,
                  email: user.email,
                  role: user.role,
                  workspaceName: user.workspace?.name,
                ),
                SizedBox(height: 16.h),
                Center(
                  child: AppButton(
                    text: 'edit_profile'.tr(),
                    width: 140.w,
                    height: 40.h,
                    isOutlined: true,
                    onTap: () => context.push(Routes.editProfile, arguments: {
                      'name': user.name,
                      'email': user.email,
                    }),
                  ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.1),
                ),
                SizedBox(height: 32.h),
                const ProfileLanguageTile(),
                SizedBox(height: 48.h),
                const ProfileLogoutButton(),
              ],
            ),
          _ => const SizedBox(),
        },
      ),
    );
  }
}
